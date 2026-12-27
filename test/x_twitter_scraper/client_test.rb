# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require "logger"
require_relative "test_helper"

class XTwitterScraperTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
  end

  def setup
    super
    Thread.current.thread_variable_set(:mock_sleep, [])
  end

  def teardown
    Thread.current.thread_variable_set(:mock_sleep, nil)
    WebMock.reset!
    super
  end

  private def authenticated_client(base_url = "https://api.example.test/v1")
    XTwitterScraper::Client.new(base_url: base_url, api_key: "canary-key", bearer_token: "canary-token")
  end

  URLS_WITH_USERINFO = %w[
    https://user:pass@api.example.test/x
    https://user@api.example.test/x
    https://:pass@api.example.test/x
    https://@api.example.test/x
    https://:@api.example.test/x
    //user:pass@api.example.test/x
    //@api.example.test/x
  ].freeze

  INVALID_HTTP_URLS = %w[
    ftp://api.example.test/x
    file:///canary-path
    ws://api.example.test/x
    wss://api.example.test/x
    javascript:canary
    data:text/plain,canary
    https:///no-host
    ///no-host
    //
    https://:443/no-host
    https://api.example.test:0/x
    https://api.example.test:65536/x
  ].freeze

  MALFORMED_URLS = [
    "https://api.example.test/canary path?token=canary-query",
    "https://api.example.test:canary-port/x",
    "https://api.example.test:/x",
    "https://api.example.test/x?token=canary query",
    "https://[::1/canary-path",
    "/\\evil.test",
    "\\\\evil.test",
    "https://api.example.test\\@evil.test"
  ].freeze

  private def assert_origin_error(&)
    error = assert_raises(ArgumentError, &)
    assert_equal("Request URL must match the configured base URL origin.", error.message)
    assert_nil(error.cause)
  end

  private def assert_send_request_rejected(client, url)
    request = {
      method: :get,
      url: url,
      headers: {"Authorization" => "Bearer canary-token"},
      body: nil,
      max_retries: 0,
      timeout: 1.0
    }

    [0, 1, 19].each do |count|
      assert_origin_error do
        client.send_request(request, redirect_count: count, retry_count: count, send_retry_header: false)
      end
    end
  end

  def test_base_url_rejects_userinfo
    URLS_WITH_USERINFO.each do |url|
      assert_origin_error { authenticated_client(url) }
    end
  end

  def test_base_url_requires_http_or_https_and_a_host
    ["", "/relative/base", "//api.example.test/x", *INVALID_HTTP_URLS].each do |url|
      assert_origin_error { authenticated_client(url) }
    end
  end

  def test_malformed_urls_are_redacted
    client = authenticated_client
    client.define_singleton_method(:auth_headers) { |**| raise Minitest::Assertion }
    MALFORMED_URLS.each do |url|
      assert_origin_error { authenticated_client(url) }
      assert_origin_error { client.request(method: :get, path: url) }
    end
    invalid = URI("https://api.example.test/x")
    invalid.define_singleton_method(:to_s) { raise URI::InvalidComponentError, "canary-query" }
    assert_origin_error { authenticated_client(invalid) }
    assert_send_request_rejected(client, invalid)
    assert_not_requested(:any, /./)
  end

  def test_first_request_rejects_invalid_urls_before_authentication
    client = authenticated_client
    client.define_singleton_method(:auth_headers) { |**| raise Minitest::Assertion }
    paths = [
      *URLS_WITH_USERINFO,
      *INVALID_HTTP_URLS,
      "https://other.example.test/path?token=canary-query",
      "//other.example.test/path",
      "https://api.example.test@other.example.test/path",
      "http://api.example.test:443/path",
      "https://api.example.test:8443/path",
      ["//%s/path", "other.example.test"],
      ["//%s/path", "user@api.example.test"]
    ]

    paths.each do |path|
      assert_origin_error { client.request(method: :post, path: path, body: {value: "canary-body"}) }
    end
    assert_not_requested(:any, /./)
  end

  def test_uri_objects_reject_userinfo_in_fields_or_authority
    client = authenticated_client
    stub_request(:any, /./).to_return_json(body: {})
    urls = URLS_WITH_USERINFO.map do |raw|
      uri = URI(raw)
      uri.define_singleton_method(:to_s) { raw } if raw.include?("//@")
      uri
    end
    authority = URI("https://api.example.test/x")
    authority.define_singleton_method(:authority) { "@api.example.test" }

    password_only = URI("https://api.example.test/x")
    password_only.instance_variable_set(:@password, "canary-pass")

    [*urls, authority, password_only].each do |url|
      assert_origin_error { authenticated_client(url) }
      assert_send_request_rejected(client, url)
    end
    assert_not_requested(:any, /./)
  end

  def test_uri_generic_without_authority_method_is_supported
    no_authority_class = Class.new(URI::Generic) do
      undef_method :authority if method_defined?(:authority)
    end

    valid_base = no_authority_class.build(scheme: "https", host: "api.example.test", path: "/v1")
    client = authenticated_client(valid_base)
    stub = stub_request(:get, "https://api.example.test/v1/account").to_return_json(status: 200, body: {})

    client.account.retrieve
    assert_requested(stub)

    valid_target = no_authority_class.build(scheme: "https", host: "api.example.test", path: "/v1/account")
    client.send_request(
      {method: :get, url: valid_target, headers: {}, body: nil, max_retries: 0, timeout: 1.0},
      redirect_count: 0,
      retry_count: 0,
      send_retry_header: false
    )

    rejected = [
      no_authority_class.build(path: "/relative/canary"),
      no_authority_class.build(scheme: "ftp", host: "api.example.test", path: "/canary"),
      no_authority_class.build(scheme: "https", userinfo: "user:pass", host: "api.example.test", path: "/x")
    ]
    rejected.each do |uri|
      assert_origin_error { authenticated_client(uri) }
      assert_send_request_rejected(client, uri)
    end
  end

  def test_send_request_rejects_mismatched_serialized_origin
    client = authenticated_client
    stub_request(:any, /./).to_return_json(body: {})
    spoofed = URI("https://api.example.test/v1/account")
    spoofed.define_singleton_method(:to_s) { "https://evil.example.test/v1/account" }

    assert_send_request_rejected(client, spoofed)
    assert_not_requested(:any, /./)
  end

  def test_malformed_redirect_location_redacts_header_value
    stub_request(:get, "http://localhost/account").to_return(
      status: 302,
      headers: {"location" => "https://[::1/canary-redirect"}
    )

    client = XTwitterScraper::Client.new(base_url: "http://localhost", api_key: "My API Key")
    error = assert_raises(XTwitterScraper::Errors::APIConnectionError) { client.account.retrieve }

    assert_equal("Server responded with status 302 but no valid location header.", error.message)
    refute_includes(error.message, "canary-redirect")
  end

  def test_send_request_checks_the_first_origin_even_with_supplied_counters
    client = authenticated_client
    stub_request(:any, /./).to_return_json(body: {})
    urls = [
      "https://api.example.test/path",
      nil,
      *URLS_WITH_USERINFO,
      *MALFORMED_URLS,
      URI("https://api.example.test:8443/path"),
      URI("/relative/path"),
      *INVALID_HTTP_URLS.map { URI(_1) }
    ]

    urls.each { |url| assert_send_request_rejected(client, url) }
    assert_not_requested(:any, /./)
  end

  def test_at_signs_in_paths_and_queries
    client = authenticated_client(URI("https://api.example.test/v1"))
    stub = stub_request(:get, "https://api.example.test/users/@handle").with(
      query: {"q" => "a@b.com"}
    ).to_return_json(body: {})

    client.request(method: :get, path: "/users/@handle?q=a@b.com")
    assert_requested(stub)
  end

  def test_first_request_accepts_the_configured_origin
    cases = {
      "https://API.example.test/v1" => "https://api.example.test:443/account",
      "http://api.example.test:80/v1" => "//API.example.test/account",
      "https://api.example.test:8443/v1" => "https://api.example.test:8443/account"
    }
    cases.each do |base, path|
      client = authenticated_client(base)
      stub = stub_request(:get, URI.join(base, path)).with(
        headers: {"X-Api-Key" => "canary-key", "Authorization" => "Bearer canary-token"}
      ).to_return_json(body: {})

      client.request(method: :get, path: path)
      assert_requested(stub)
    end
  end

  def test_path_ids_stay_in_their_segments_on_the_final_request
    client = authenticated_client
    stub_request(:get, /./).to_return_json(body: {})

    client.x.sports.list_posts("../a/b?c#d%2F", league: "a/../?b#c%2E", cursor: "next")

    assert_requested(:get, /./) do |request|
      expected = "/v1/x/sports/a%2F..%2F%3Fb%23c%252E/games/..%2Fa%2Fb%3Fc%23d%252F/posts"
      assert_equal(expected, request.uri.path)
      assert_equal("cursor=next", request.uri.query)
      assert_nil(request.uri.fragment)
    end
  end

  def test_invalid_path_ids_never_reach_the_transport
    client = authenticated_client
    stub_request(:any, /./).to_return_json(body: {})

    ["", ".", ".."].each do |id|
      assert_raises(ArgumentError) { client.x.sports.list_posts(id, league: :nfl) }
      assert_raises(ArgumentError) { client.x.sports.list_posts("1", league: id) }
    end
    assert_not_requested(:any, /./)
  end

  def test_debug_output_omits_client_credentials_and_error_details
    client = authenticated_client(
      "https://api.example.test/canary-path?key=canary-query#canary-fragment"
    )
    client.headers["x-custom"] = "canary-header"
    stub_request(:post, /failure/).to_return_json(
      status: 400,
      headers: {"Set-Cookie" => "canary-response-cookie"},
      body: {error: "canary-response"}
    )
    log = StringIO.new
    logger = Logger.new(log)
    logger.debug(client.inspect)
    error = assert_raises(XTwitterScraper::Errors::BadRequestError) do
      client.request(
        method: :post,
        path: "failure?token=canary-request-query",
        headers: {"Cookie" => "canary-cookie"},
        body: {value: "canary-body"}
      )
    end
    logger.debug(error)
    logger.debug(error.inspect)

    assert_includes(log.string, "XTwitterScraper::Client")
    assert_includes(log.string, "base_url=https://api.example.test ")
    assert_equal("Request failed with HTTP status 400.", error.message)
    assert_includes(log.string, "HTTP status 400")
    refute_includes(log.string, "canary")
    assert_equal("canary-response-cookie", error.headers.fetch("set-cookie"))
    assert_equal({error: "canary-response"}, error.body)
    assert_equal("token=canary-request-query", error.url.query)
  end

  def test_requests_retries_errors_and_streams_produce_no_debug_output
    client = authenticated_client
    stub = stub_request(:post, "https://api.example.test/v1/run?token=canary-query").with(
      headers: {
        "X-Api-Key" => "canary-key",
        "Authorization" => "Bearer canary-token",
        "Cookie" => "canary-cookie"
      },
      body: {value: "canary-request"}
    ).to_return_json(
      {status: 503, body: {error: "canary-retry"}},
      {status: 200, headers: {"Set-Cookie" => "canary-response-cookie"}, body: {value: "canary-response"}}
    )
    stub_request(:get, "https://api.example.test/v1/failure")
      .to_return_json(status: 400, body: {error: "canary-error"})
    stub_request(:get, "https://api.example.test/v1/events/stream").to_return(
      headers: {"Content-Type" => "text/event-stream"},
      body: "data: {\"id\":\"canary-event\"}\n\n"
    )

    output = capture_subprocess_io do
      result = client.request(
        method: :post,
        path: "run?token=canary-query",
        headers: {"Cookie" => "canary-cookie"},
        body: {value: "canary-request"}
      )
      assert_equal({value: "canary-response"}, result)
      assert_requested(stub, times: 2)
      assert_raises(XTwitterScraper::Errors::BadRequestError) do
        client.request(method: :get, path: "failure")
      end
      assert_equal(["canary-event"], client.events.stream(last_event_id: "canary-id").map(&:id))
    end
    assert_equal(["", ""], output)
  end

  def test_client_default_request_default_retry_attempts
    stub_request(:get, "http://localhost/account").to_return_json(status: 500, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve
    end

    assert_requested(:any, /./, times: 3)
  end

  def test_client_given_request_default_retry_attempts
    stub_request(:get, "http://localhost/account").to_return_json(status: 500, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token",
        max_retries: 3
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_default_request_given_retry_attempts
    stub_request(:get, "http://localhost/account").to_return_json(status: 500, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve(request_options: {max_retries: 3})
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_given_request_given_retry_attempts
    stub_request(:get, "http://localhost/account").to_return_json(status: 500, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token",
        max_retries: 3
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve(request_options: {max_retries: 4})
    end

    assert_requested(:any, /./, times: 5)
  end

  def test_client_retry_after_seconds
    stub_request(:get, "http://localhost/account").to_return_json(
      status: 500,
      headers: {"retry-after" => "1.3"},
      body: {}
    )

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token",
        max_retries: 1
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_client_retry_after_date
    time_now = Time.now

    stub_request(:get, "http://localhost/account").to_return_json(
      status: 500,
      headers: {"retry-after" => (time_now + 10).httpdate},
      body: {}
    )

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token",
        max_retries: 1
      )

    Thread.current.thread_variable_set(:time_now, time_now)
    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve
    end
    Thread.current.thread_variable_set(:time_now, nil)

    assert_requested(:any, /./, times: 2)
    assert_in_delta(10, Thread.current.thread_variable_get(:mock_sleep).last, 1.0)
  end

  def test_client_retry_after_ms
    stub_request(:get, "http://localhost/account").to_return_json(
      status: 500,
      headers: {"retry-after-ms" => "1300"},
      body: {}
    )

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token",
        max_retries: 1
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_a_file_answer_keeps_the_body_as_it_came
    client = XTwitterScraper::Client.new(base_url: "http://localhost", api_key: "My API Key")
    json = "[\n  {\"xUsername\": \"nasa\", \"score\": 1.0, \"bio\": \"\\u00e9 / \\/\"}\n]\n"
    calls = {
      "/extractions/42/export" => -> { client.extractions.export_results("42", format_: :json) },
      "/draws/42/export" => -> { client.draws.export("42", format_: :json) },
      "/activity" => -> { client.activity.export(format_: :json) },
      "/support/attachments/att_1" => -> { client.support.attachments.download("att_1") }
    }
    bodies = {
      "application/json; charset=utf-8" => json,
      "application/json" => "[]",
      "application/jsonl" => "{\"id\": 1}\n{\"id\": 2}\n",
      "text/event-stream" => "data: 1\n\n",
      "text/csv; charset=utf-8" => "id\n1\n"
    }

    calls.each do |path, call|
      bodies.each do |type, body|
        stub_request(:get, %r{\Ahttp://localhost#{path}(\?|\z)})
          .to_return(status: 200, body: body, headers: {"content-type" => type})
        answer = call.call

        assert_instance_of(StringIO, answer, "#{path}, #{type}")
        assert_equal(body, answer.read, "#{path}, #{type}")
      end
    end
  end

  def test_every_request_names_the_ruby_sdk_for_xquik
    stub_request(:get, "http://localhost/account").to_return_json(status: 200, body: {})

    x_twitter_scraper = XTwitterScraper::Client.new(base_url: "http://localhost", api_key: "My API Key")
    x_twitter_scraper.account.retrieve

    assert_requested(:any, /./, headers: {"x-xquik-sdk" => "ruby", "x-stainless-lang" => "ruby"})
  end

  def test_retry_count_header
    stub_request(:get, "http://localhost/account").to_return_json(status: 500, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve
    end

    3.times do
      assert_requested(:any, /./, headers: {"x-stainless-retry-count" => _1})
    end
  end

  def test_omit_retry_count_header
    stub_request(:get, "http://localhost/account").to_return_json(status: 500, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve(request_options: {extra_headers: {"x-stainless-retry-count" => nil}})
    end

    assert_requested(:any, /./, times: 3) do
      refute_includes(_1.headers.keys.map(&:downcase), "x-stainless-retry-count")
    end
  end

  def test_overwrite_retry_count_header
    stub_request(:get, "http://localhost/account").to_return_json(status: 500, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::InternalServerError) do
      x_twitter_scraper.account.retrieve(request_options: {extra_headers: {"x-stainless-retry-count" => "42"}})
    end

    assert_requested(:any, /./, headers: {"x-stainless-retry-count" => "42"}, times: 3)
  end

  def test_client_redirect_307
    stub_request(:get, "http://localhost/account").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::APIConnectionError) do
      x_twitter_scraper.account.retrieve(request_options: {extra_headers: {}})
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first

    assert_requested(:any, "http://localhost/redirected", times: XTwitterScraper::Client::MAX_REDIRECTS) do
      assert_equal(recorded.method, _1.method)
      assert_nil(recorded.body)
      assert_nil(_1.body)
      assert_nil(recorded.headers.transform_keys(&:downcase)["content-type"])
      assert_nil(_1.headers.transform_keys(&:downcase)["content-type"])
    end
  end

  def test_client_redirect_303
    stub_request(:get, "http://localhost/account").to_return_json(
      status: 303,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:get, "http://localhost/redirected").to_return(
      status: 303,
      headers: {"location" => "/redirected"}
    )

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::APIConnectionError) do
      x_twitter_scraper.account.retrieve(request_options: {extra_headers: {}})
    end

    assert_requested(:get, "http://localhost/redirected", times: XTwitterScraper::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "content-type")
      assert_nil(_1.body)
    end
  end

  def test_client_redirect_auth_keep_same_origin
    stub_request(:get, "http://localhost/account").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::APIConnectionError) do
      x_twitter_scraper.account.retrieve(request_options: {extra_headers: {"authorization" => "Bearer xyz"}})
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first
    auth_header = recorded.headers.transform_keys(&:downcase).fetch("authorization")

    assert_equal("Bearer xyz", auth_header)
    assert_requested(:any, "http://localhost/redirected", times: XTwitterScraper::Client::MAX_REDIRECTS) do
      auth_header = _1.headers.transform_keys(&:downcase).fetch("authorization")
      assert_equal("Bearer xyz", auth_header)
    end
  end

  def test_client_redirect_auth_strip_cross_origin
    stub_request(:get, "http://localhost/account").to_return_json(
      status: 307,
      headers: {"location" => "https://example.com/redirected"},
      body: {}
    )
    stub_request(:any, "https://example.com/redirected").to_return(
      status: 307,
      headers: {"location" => "https://example.com/redirected"}
    )

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    assert_raises(XTwitterScraper::Errors::APIConnectionError) do
      x_twitter_scraper.account.retrieve(request_options: {extra_headers: {"authorization" => "Bearer xyz"}})
    end

    assert_requested(:any, "https://example.com/redirected", times: XTwitterScraper::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "authorization")
    end
  end

  def test_client_redirect_origin_headers
    origin_headers = {
      "authorization" => "Bearer xyz",
      "cookie" => "session=test",
      "idempotency-key" => "test-idempotency-key",
      "proxy-authorization" => "Basic dGVzdA==",
      "x-api-key" => "My API Key"
    }
    [301, 302, 303, 307, 308].each do |status|
      WebMock.reset!
      sent = []
      record = lambda do |location|
        lambda do |request|
          sent << request.headers.transform_keys(&:downcase)
          {status: location ? status : 200, headers: {"location" => location}.compact}
        end
      end
      stub_request(:get, "http://localhost/account").to_return(record.call("/next"))
      stub_request(:get, "http://localhost/next").to_return(record.call("http://localhost:8080/content"))
      stub_request(:get, "http://localhost:8080/content").to_return(record.call("http://localhost/back"))
      stub_request(:get, "http://localhost/back").to_return(record.call(nil))

      x_twitter_scraper = XTwitterScraper::Client.new(base_url: "http://localhost", api_key: "My API Key")
      x_twitter_scraper.request(
        method: :get,
        path: "account",
        options: {extra_headers: origin_headers.except("x-api-key")}
      )

      assert_equal(4, sent.length)
      sent.first(2).each { |headers| assert_equal(origin_headers, headers.slice(*origin_headers.keys)) }
      sent.last(2).each do |headers|
        assert_empty(headers.slice(*origin_headers.keys))
        assert_equal("ruby", headers.fetch("x-xquik-sdk"))
      end
    end
  end

  def test_default_headers
    stub_request(:get, "http://localhost/account").to_return_json(status: 200, body: {})

    x_twitter_scraper =
      XTwitterScraper::Client.new(
        base_url: "http://localhost",
        api_key: "My API Key",
        bearer_token: "My Bearer Token"
      )

    x_twitter_scraper.account.retrieve

    assert_requested(:any, /./) do |req|
      headers = req.headers.transform_keys(&:downcase)
      expected = req.body.nil? ? ["accept"] : %w[accept content-type]
      headers.fetch_values(*expected).each { refute_empty(_1) }
    end
  end
end
