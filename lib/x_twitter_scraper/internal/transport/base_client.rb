# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Internal
    module Transport
      class BaseClient
        extend XTwitterScraper::Internal::Util::SorbetRuntimeSupport

        MAX_REDIRECTS = 20

        # rubocop:disable-next Style/MutableConstant
        PLATFORM_HEADERS =
          {
            "x-stainless-arch" => XTwitterScraper::Internal::Util.arch,
            "x-stainless-lang" => "ruby",
            "x-stainless-os" => XTwitterScraper::Internal::Util.os,
            "x-stainless-package-version" => XTwitterScraper::VERSION,
            "x-stainless-runtime" => ::RUBY_ENGINE,
            "x-stainless-runtime-version" => ::RUBY_ENGINE_VERSION,
            "x-xquik-sdk" => "ruby"
          }

        class << self
          def validate!(req)
            keys = [
              :method,
              :path,
              :query,
              :headers,
              :body,
              :unwrap,
              :page,
              :stream,
              :model,
              :security,
              :options
            ]
            case req
            in Hash
              req.each_key do |k|
                unless keys.include?(k)
                  raise ArgumentError.new("Request `req` keys must be one of #{keys}, got #{k.inspect}")
                end
              end
            else
              raise ArgumentError.new("Request `req` must be a Hash or RequestOptions, got #{req.inspect}")
            end
          end

          def should_retry?(status, headers:)
            coerced = XTwitterScraper::Internal::Util.coerce_boolean(headers["x-should-retry"])
            case [coerced, status]
            in [true | false, _]
              coerced
            in [_, 408 | 409 | 429 | (500..)]
              true
            else
              false
            end
          end

          def follow_redirect(request, status:, response_headers:)
            method, url, headers = request.fetch_values(:method, :url, :headers)
            location =
              Kernel.then do
                URI.join(url, response_headers["location"])
              rescue ArgumentError, URI::InvalidURIError
                message = "Server responded with status #{status} but no valid location header."
                raise XTwitterScraper::Errors::APIConnectionError.new(
                  url: url,
                  response: response_headers,
                  message: message
                )
              end

            request = {**request, url: location}

            case [url.scheme, location.scheme]
            in ["https", "http"]
              message = "Tried to redirect to a insecure URL"
              raise XTwitterScraper::Errors::APIConnectionError.new(
                url: url,
                response: response_headers,
                message: message
              )
            else
              nil
            end

            case [status, method]
            in [301 | 302, :post] | [303, _]
              drop = %w[content-encoding content-language content-length content-location content-type]
              request = {
                **request,
                method: method == :head ? :head : :get,
                headers: headers.except(*drop),
                body: nil
              }
            else
            end

            if XTwitterScraper::Internal::Util.uri_origin(url) != XTwitterScraper::Internal::Util.uri_origin(location)
              unless request[:body].nil?
                raise XTwitterScraper::Errors::APIConnectionError.new(
                  url: url,
                  response: response_headers,
                  message: "Cannot resend a request body to another origin after a redirect"
                )
              end
              drop = %w[authorization cookie host idempotency-key proxy-authorization x-api-key]
              kept = request.fetch(:headers).reject { |name, _| drop.include?(name.to_s.downcase) }
              request = {**request, headers: kept}
            end

            request
          end

          def reap_connection!(status, stream:)
            case status
            in (..199) | (300..499)
              stream&.each { next }
            in XTwitterScraper::Errors::APIConnectionError | (500..)
              XTwitterScraper::Internal::Util.close_fused!(stream)
            else
            end
          end
        end

        attr_reader :base_url, :timeout, :max_retries, :initial_retry_delay, :max_retry_delay, :headers, :idempotency_header, :requester

        def initialize(
          base_url:,
          timeout: 0.0,
          max_retries: 0,
          initial_retry_delay: 0.0,
          max_retry_delay: 0.0,
          headers: {},
          idempotency_header: nil
        )
          @requester = XTwitterScraper::Internal::Transport::PooledNetRequester.new
          @headers = XTwitterScraper::Internal::Util.normalized_headers(
            self.class::PLATFORM_HEADERS,
            {
              "accept" => "application/json",
              "content-type" => "application/json",
              "user-agent" => user_agent
            },
            headers
          )
          @base_url_components = XTwitterScraper::Internal::Util.parse_uri(base_url)
          @base_url = XTwitterScraper::Internal::Util.unparse_uri(@base_url_components)
          @base_origin = XTwitterScraper::Internal::Util.uri_origin(@base_url)
          @idempotency_header = idempotency_header&.to_s&.downcase
          @timeout = timeout
          @max_retries = max_retries
          @initial_retry_delay = initial_retry_delay
          @max_retry_delay = max_retry_delay
        end

        private def auth_headers = {}

        private def user_agent = "#{self.class.name}/Ruby #{XTwitterScraper::VERSION}"

        private def generate_idempotency_key = "stainless-ruby-retry-#{SecureRandom.uuid}"

        private def validate_origin!(url)
          return if XTwitterScraper::Internal::Util.uri_origin(url) == @base_origin

          raise ArgumentError.new(XTwitterScraper::Internal::Util::ORIGIN_ERROR)
        end

        private def build_request(req, opts)
          method, uninterpolated_path = req.fetch_values(:method, :path)

          path = XTwitterScraper::Internal::Util.interpolate_path(uninterpolated_path)

          query = XTwitterScraper::Internal::Util.deep_merge(req[:query].to_h, opts[:extra_query].to_h)
          url = XTwitterScraper::Internal::Util.join_parsed_uri(
            @base_url_components,
            {**req, path: path, query: query}
          )
          validate_origin!(url)

          headers = XTwitterScraper::Internal::Util.normalized_headers(
            @headers,
            auth_headers(
              security: req.fetch(
                :security, {auth_api_key: true, oauth_bearer: true}
              )
            ),
            req[:headers].to_h,
            opts[:extra_headers].to_h
          )

          if @idempotency_header &&
             !headers.key?(@idempotency_header) &&
             (!Net::HTTP::IDEMPOTENT_METHODS_.include?(method.to_s.upcase) || opts.key?(:idempotency_key))
            headers[@idempotency_header] = opts.fetch(:idempotency_key) { generate_idempotency_key }
          end

          unless headers.key?("x-stainless-retry-count")
            headers["x-stainless-retry-count"] = "0"
          end

          timeout = opts.fetch(:timeout, @timeout).to_f.clamp(0..)
          unless headers.key?("x-stainless-timeout") || timeout.zero?
            headers["x-stainless-timeout"] = timeout.to_s
          end

          headers.reject! { |_, v| v.to_s.empty? }

          body =
            case method
            in :get | :head | :options | :trace
              nil
            else
              XTwitterScraper::Internal::Util.deep_merge(*[req[:body], opts[:extra_body]].compact)
            end

          headers.delete("content-type") if body.nil? && !req.key?(:body)

          headers, encoded = XTwitterScraper::Internal::Util.encode_content(headers, body)
          {
            method: method,
            url: url,
            headers: headers,
            body: encoded,
            max_retries: opts.fetch(:max_retries, @max_retries),
            timeout: timeout
          }
        end

        private def retry_delay(headers, retry_count:)
          span = Float(headers["retry-after-ms"], exception: false)&.then { _1 / 1000 }
          return span if span

          retry_header = headers["retry-after"]
          return span if (span = Float(retry_header, exception: false))

          span = retry_header&.then do
            Time.httpdate(_1) - Time.now
          rescue ArgumentError
            nil
          end
          return span if span

          scale = retry_count**2
          jitter = 1 - (0.25 * rand)
          (@initial_retry_delay * scale * jitter).clamp(0, @max_retry_delay)
        end

        def send_request(request, redirect_count:, retry_count:, send_retry_header:)
          url = request.fetch(:url)
          validate_origin!(url)
          parsed = XTwitterScraper::Internal::Util.parse_uri(url)
          validate_origin!(XTwitterScraper::Internal::Util.unparse_uri(parsed))
          perform_request(request, redirect_count:, retry_count:, send_retry_header:)
        end

        private def perform_request(request, redirect_count:, retry_count:, send_retry_header:)
          url, headers, max_retries, timeout = request.fetch_values(:url, :headers, :max_retries, :timeout)
          input = {**request.except(:timeout), deadline: XTwitterScraper::Internal::Util.monotonic_secs + timeout}

          if send_retry_header
            headers["x-stainless-retry-count"] = retry_count.to_s
          end

          begin
            status, response, stream = @requester.execute(input)
          rescue XTwitterScraper::Errors::APIConnectionError => e
            status = e
          end
          headers = XTwitterScraper::Internal::Util.normalized_headers(response&.each_header&.to_h)

          case status
          in ..299
            [status, response, stream]
          in 300..399 if redirect_count >= self.class::MAX_REDIRECTS
            self.class.reap_connection!(status, stream: stream)

            message = "Failed to complete the request within #{self.class::MAX_REDIRECTS} redirects."
            raise XTwitterScraper::Errors::APIConnectionError.new(
              url: url,
              response: response,
              message: message
            )
          in 300..399
            self.class.reap_connection!(status, stream: stream)

            request = self.class.follow_redirect(request, status: status, response_headers: headers)
            perform_request(
              request,
              redirect_count: redirect_count + 1,
              retry_count: retry_count,
              send_retry_header: send_retry_header
            )
          in XTwitterScraper::Errors::APIConnectionError if retry_count >= max_retries
            raise status
          in (400..) if retry_count >= max_retries || !self.class.should_retry?(status, headers: headers)
            decoded = Kernel.then do
              XTwitterScraper::Internal::Util.decode_content(headers, stream: stream, suppress_error: true)
            ensure
              self.class.reap_connection!(status, stream: stream)
            end

            raise XTwitterScraper::Errors::APIStatusError.for(
              url: url,
              status: status,
              headers: headers,
              body: decoded,
              request: nil,
              response: response
            )
          in (400..) | XTwitterScraper::Errors::APIConnectionError
            self.class.reap_connection!(status, stream: stream)

            delay = retry_delay(response || {}, retry_count: retry_count)
            sleep(delay)

            perform_request(
              request,
              redirect_count: redirect_count,
              retry_count: retry_count + 1,
              send_retry_header: send_retry_header
            )
          end
        end

        def request(req)
          self.class.validate!(req)
          model = req.fetch(:model) { XTwitterScraper::Internal::Type::Unknown }
          opts = req[:options].to_h
          unwrap = req[:unwrap]
          XTwitterScraper::RequestOptions.validate!(opts)
          request = build_request(req.except(:options), opts)
          url = request.fetch(:url)

          send_retry_header = request.fetch(:headers)["x-stainless-retry-count"] == "0"
          status, response, stream = send_request(
            request,
            redirect_count: 0,
            retry_count: 0,
            send_retry_header: send_retry_header
          )

          headers = XTwitterScraper::Internal::Util.normalized_headers(response.each_header.to_h)
          decoded =
            XTwitterScraper::Internal::Util.decode_content(headers, stream: stream, raw: model == StringIO)
          case req
          in {stream: Class => st}
            st.new(
              model: model,
              url: url,
              status: status,
              headers: headers,
              response: response,
              unwrap: unwrap,
              stream: decoded
            )
          in {page: Class => page}
            page.new(client: self, req: req, headers: headers, page_data: decoded)
          else
            unwrapped = XTwitterScraper::Internal::Util.dig(decoded, unwrap)
            XTwitterScraper::Internal::Type::Converter.coerce(model, unwrapped)
          end
        end

        def inspect
          "#<#{self.class.name}:0x#{object_id.to_s(16)} base_url=#{@base_origin} " \
            "max_retries=#{@max_retries} timeout=#{@timeout}>"
        end

        define_sorbet_constant!(:RequestComponents) do
          T.type_alias do
            {
              method: Symbol,
              path: T.any(String, T::Array[String]),
              query: T.nilable(T::Hash[String, T.nilable(T.any(T::Array[String], String))]),
              headers: T.nilable(
                T::Hash[String,
                        T.nilable(
                          T.any(
                            String,
                            Integer,
                            T::Array[T.nilable(T.any(String, Integer))]
                          )
                        )]
              ),
              body: T.nilable(T.anything),
              unwrap: T.nilable(
                T.any(
                  Symbol,
                  Integer,
                  T::Array[T.any(Symbol, Integer)],
                  T.proc.params(arg0: T.anything).returns(T.anything)
                )
              ),
              page: T.nilable(T::Class[XTwitterScraper::Internal::Type::BasePage[XTwitterScraper::Internal::Type::BaseModel]]),
              stream: T.nilable(T::Class[T.anything]),
              model: T.nilable(XTwitterScraper::Internal::Type::Converter::Input),
              security: T.nilable({auth_api_key: T::Boolean, oauth_bearer: T::Boolean}),
              options: T.nilable(XTwitterScraper::RequestOptions::OrHash)
            }
          end
        end
        define_sorbet_constant!(:RequestInput) do
          T.type_alias do
            {
              method: Symbol,
              url: URI::Generic,
              headers: T::Hash[String, String],
              body: T.anything,
              max_retries: Integer,
              timeout: Float
            }
          end
        end
      end
    end
  end
end
