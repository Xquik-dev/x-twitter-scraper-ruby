# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    class Error < XTwitterScraper::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(XTwitterScraper::Error, XTwitterScraper::Internal::AnyHash)
        end

      sig do
        returns(
          T.any(
            XTwitterScraper::Error::Error::LegacyErrorCode::OrSymbol,
            XTwitterScraper::Error::Error::StructuredError
          )
        )
      end
      attr_accessor :error

      # Human-readable error guidance.
      sig { returns(T.nilable(String)) }
      attr_reader :message

      sig { params(message: String).void }
      attr_writer :message

      sig { returns(T.nilable(String)) }
      attr_reader :parameter

      sig { params(parameter: String).void }
      attr_writer :parameter

      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :required

      sig { params(required: T::Array[String]).void }
      attr_writer :required

      sig { returns(T.nilable(Symbol)) }
      attr_reader :required_permission

      sig { params(required_permission: Symbol).void }
      attr_writer :required_permission

      sig { returns(T.nilable(Symbol)) }
      attr_reader :required_scope

      sig { params(required_scope: Symbol).void }
      attr_writer :required_scope

      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :allowed_fields

      sig { params(allowed_fields: T::Array[String]).void }
      attr_writer :allowed_fields

      sig { returns(T.nilable(T::Array[XTwitterScraper::Models::Error::FieldError])) }
      attr_reader :field_errors

      sig { params(field_errors: T::Array[XTwitterScraper::Models::Error::FieldError]).void }
      attr_writer :field_errors

      sig { returns(T.nilable(T::Array[XTwitterScraper::Models::X::TweetListResponse::Skipped])) }
      attr_reader :skipped

      sig { params(skipped: T::Array[XTwitterScraper::Models::X::TweetListResponse::Skipped]).void }
      attr_writer :skipped

      # Machine-readable reason for the error.
      sig { returns(T.nilable(String)) }
      attr_reader :reason

      sig { params(reason: String).void }
      attr_writer :reason

      # Seconds until the next permitted request.
      sig { returns(T.nilable(Integer)) }
      attr_reader :retry_after

      sig { params(retry_after: Integer).void }
      attr_writer :retry_after

      # Required wait in milliseconds.
      sig { returns(T.nilable(Integer)) }
      attr_reader :retry_after_ms

      sig { params(retry_after_ms: Integer).void }
      attr_writer :retry_after_ms

      # What to do next. Every JSON error answer has one, except 499 when the caller
      # already hung up. A temporary error says to wait, then send the same request
      # again. Retry-After names the wait when sent. Any other error names the change it
      # needs and says the same request fails the same way.
      sig { returns(T.nilable(String)) }
      attr_reader :next_step

      sig { params(next_step: String).void }
      attr_writer :next_step

      # Error response. Default v1 returns a legacy string error code. Send
      # `xquik-api-contract: 2026-04-29` to receive the structured best-practice error
      # object.
      sig do
        params(
          error:
            T.any(
              XTwitterScraper::Error::Error::LegacyErrorCode::OrSymbol,
              XTwitterScraper::Error::Error::StructuredError::OrHash
            ),
          message: String,
          parameter: String,
          required: T::Array[String],
          required_permission: Symbol,
          required_scope: Symbol,
          allowed_fields: T::Array[String],
          field_errors: T::Array[XTwitterScraper::Models::Error::FieldError],
          skipped: T::Array[XTwitterScraper::Models::X::TweetListResponse::Skipped],
          reason: String,
          retry_after: Integer,
          retry_after_ms: Integer,
          next_step: String
        ).returns(T.attached_class)
      end
      def self.new(
        error:,
        # Human-readable error guidance.
        message: nil,
        parameter: nil,
        required: nil,
        required_permission: nil,
        required_scope: nil,
        allowed_fields: nil,
        field_errors: nil,
        skipped: nil,
        # Machine-readable reason for the error.
        reason: nil,
        # Seconds until the next permitted request.
        retry_after: nil,
        # Required wait in milliseconds.
        retry_after_ms: nil,
        # What to do next. Every JSON error answer has one, except 499 when the caller
        # already hung up. A temporary error says to wait, then send the same request
        # again. Retry-After names the wait when sent. Any other error names the change it
        # needs and says the same request fails the same way.
        next_step: nil
      )
      end

      sig do
        override.returns(
          {
            error:
              T.any(
                XTwitterScraper::Error::Error::LegacyErrorCode::OrSymbol,
                XTwitterScraper::Error::Error::StructuredError
              ),
            message: String,
            parameter: String,
            required: T::Array[String],
            required_permission: Symbol,
            required_scope: Symbol,
            allowed_fields: T::Array[String],
            field_errors: T::Array[XTwitterScraper::Models::Error::FieldError],
            skipped: T::Array[XTwitterScraper::Models::X::TweetListResponse::Skipped],
            reason: String,
            retry_after: Integer,
            retry_after_ms: Integer,
            next_step: String
          }
        )
      end
      def to_hash
      end

      module RequiredScope
        extend XTwitterScraper::Internal::Type::Enum

        WRITE = T.let(:write, Symbol)
        MONITORS = T.let(:monitors, Symbol)
        EXPORTS = T.let(:exports, Symbol)
        BILLING = T.let(:billing, Symbol)
        FULL = T.let(:full, Symbol)
      end

      class FieldError < XTwitterScraper::Internal::Type::BaseModel
        sig { returns(Symbol) }
        attr_accessor :code

        sig { returns(String) }
        attr_accessor :field

        sig { returns(String) }
        attr_accessor :message

        sig { returns(Symbol) }
        attr_accessor :path

        sig { returns(T.nilable(String)) }
        attr_reader :suggestion

        sig { params(suggestion: String).void }
        attr_writer :suggestion

        sig do
          params(
            field: String,
            message: String,
            path: Symbol,
            code: Symbol,
            suggestion: String
          ).returns(T.attached_class)
        end
        def self.new(field:, message:, path:, code: :unknown_field, suggestion: nil)
        end

        sig do
          override.returns(
            { code: Symbol, field: String, message: String, path: Symbol, suggestion: String }
          )
        end
        def to_hash
        end

        module Path
          extend XTwitterScraper::Internal::Type::Enum

          FIELDS = T.let(:"query.fields", Symbol)
          OMIT = T.let(:"query.omit", Symbol)
        end
      end

      module Error
        extend XTwitterScraper::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol,
              XTwitterScraper::Error::Error::StructuredError
            )
          end

        module LegacyErrorCode
          extend XTwitterScraper::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, XTwitterScraper::Error::Error::LegacyErrorCode)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          INTERNAL_ERROR =
            T.let(
              :internal_error,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          ACCOUNT_ALREADY_CONNECTED =
            T.let(
              :account_already_connected,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          ACCOUNT_NEEDS_REAUTH =
            T.let(
              :account_needs_reauth,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          ACCOUNT_NOT_FOUND =
            T.let(
              :account_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          ACCOUNT_REQUIRED =
            T.let(
              :account_required,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          ACCOUNT_RESTRICTED =
            T.let(
              :account_restricted,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          API_KEY_LIMIT_REACHED =
            T.let(
              :api_key_limit_reached,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          ARTICLE_NOT_FOUND =
            T.let(
              :article_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          DM_NOT_PERMITTED =
            T.let(
              :dm_not_permitted,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_FORMAT =
            T.let(
              :invalid_format,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_ID =
            T.let(
              :invalid_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_INPUT =
            T.let(
              :invalid_input,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_PARAMS =
            T.let(
              :invalid_params,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_TOOL_TYPE =
            T.let(
              :invalid_tool_type,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_TWEET_ID =
            T.let(
              :invalid_tweet_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_TWEET_URL =
            T.let(
              :invalid_tweet_url,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_USER_ID =
            T.let(
              :invalid_user_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_USER_IDS =
            T.let(
              :invalid_user_ids,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_USERNAME =
            T.let(
              :invalid_username,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_JSON =
            T.let(
              :invalid_json,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_LANGUAGE =
            T.let(
              :invalid_language,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_LEAGUE =
            T.let(
              :invalid_league,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_GAME_ID =
            T.let(
              :invalid_game_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          UNSUPPORTED_LEAGUE =
            T.let(
              :unsupported_league,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          GAME_NOT_FOUND =
            T.let(
              :game_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INSUFFICIENT_CREDITS =
            T.let(
              :insufficient_credits,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          LOGIN_COOLDOWN =
            T.let(
              :login_cooldown,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          LOGIN_FAILED =
            T.let(
              :login_failed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MEDIA_DOWNLOAD_FAILED =
            T.let(
              :media_download_failed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MISSING_PARAMS =
            T.let(
              :missing_params,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MISSING_QUERY =
            T.let(
              :missing_query,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MONITOR_ALREADY_EXISTS =
            T.let(
              :monitor_already_exists,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MONITOR_PROFILE_UNAVAILABLE =
            T.let(
              :monitor_profile_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          NO_MEDIA =
            T.let(
              :no_media,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          NO_CREDITS =
            T.let(
              :no_credits,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          NO_SUBSCRIPTION =
            T.let(
              :no_subscription,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          NOT_FOUND =
            T.let(
              :not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          PAYMENT_FAILED =
            T.let(
              :payment_failed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          RATE_LIMIT_EXCEEDED =
            T.let(
              :rate_limit_exceeded,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SERVICE_UNAVAILABLE =
            T.let(
              :service_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          STYLE_NOT_FOUND =
            T.let(
              :style_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SUBSCRIPTION_INACTIVE =
            T.let(
              :subscription_inactive,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          TWEET_NOT_FOUND =
            T.let(
              :tweet_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          UNAUTHENTICATED =
            T.let(
              :unauthenticated,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          UNSUPPORTED_FIELD =
            T.let(
              :unsupported_field,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          USER_NOT_FOUND =
            T.let(
              :user_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          BODY_TOO_LARGE =
            T.let(
              :body_too_large,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          CHECKOUT_UNAVAILABLE =
            T.let(
              :checkout_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          CONNECTION_CHALLENGE_EXPIRED =
            T.let(
              :connection_challenge_expired,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          CONNECTION_CHALLENGE_INACTIVE =
            T.let(
              :connection_challenge_inactive,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          COVERAGE_CURSOR_GONE =
            T.let(
              :coverage_cursor_gone,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          COVERAGE_CURSOR_UNAVAILABLE =
            T.let(
              :coverage_cursor_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          DRAFT_NOT_FOUND =
            T.let(
              :draft_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          FAVORITERS_UNAVAILABLE =
            T.let(
              :favoriters_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          FORBIDDEN =
            T.let(
              :forbidden,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          GUEST_WALLET_UNAVAILABLE =
            T.let(
              :guest_wallet_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          GUEST_WALLETS_DISABLED =
            T.let(
              :guest_wallets_disabled,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          GUEST_WALLETS_UNAVAILABLE =
            T.let(
              :guest_wallets_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          IDEMPOTENCY_CONFLICT =
            T.let(
              :idempotency_conflict,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          IDEMPOTENCY_KEY_CONFLICT =
            T.let(
              :idempotency_key_conflict,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_COMMUNITY_ID =
            T.let(
              :invalid_community_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_COMPLETE_REPLIES_REQUEST =
            T.let(
              :invalid_complete_replies_request,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_COVERAGE_CURSOR =
            T.let(
              :invalid_coverage_cursor,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_COVERAGE_REQUEST =
            T.let(
              :invalid_coverage_request,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_IDEMPOTENCY_KEY =
            T.let(
              :invalid_idempotency_key,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_LIST_ID =
            T.let(
              :invalid_list_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_OUTPUT_OPTIONS =
            T.let(
              :invalid_output_options,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_PAYMENT_AMOUNT =
            T.let(
              :invalid_payment_amount,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_RANGE =
            T.let(
              :invalid_range,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_REPLY_OPTIONS =
            T.let(
              :invalid_reply_options,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          LOGIN_RATE_LIMITED =
            T.let(
              :login_rate_limited,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          LOGIN_SERVICE_UNAVAILABLE =
            T.let(
              :login_service_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MISSING_IDEMPOTENCY_KEY =
            T.let(
              :missing_idempotency_key,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MISSING_IDS =
            T.let(
              :missing_ids,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          NO_CACHED_STYLE =
            T.let(
              :no_cached_style,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          PASSKEY_REQUIRED =
            T.let(
              :passkey_required,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          RATE_LIMITED =
            T.let(
              :rate_limited,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          READ_REQUEST_TIMEOUT =
            T.let(
              :read_request_timeout,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          REPLIES_INCOMPLETE =
            T.let(
              :replies_incomplete,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SUPPORT_MEDIA_RATE_LIMIT =
            T.let(
              :support_media_rate_limit,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SUPPORT_REQUEST_RATE_LIMIT =
            T.let(
              :support_request_rate_limit,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          TOO_MANY_IDS =
            T.let(
              :too_many_ids,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          TOO_MANY_TWEETS =
            T.let(
              :too_many_tweets,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          UNKNOWN_FIELD =
            T.let(
              :unknown_field,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          UNSUPPORTED_MEDIA_TYPE =
            T.let(
              :unsupported_media_type,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          WEBHOOK_INACTIVE =
            T.let(
              :webhook_inactive,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          WRITE_TRACKING_UNAVAILABLE =
            T.let(
              :write_tracking_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_WRITE_UNCONFIRMED =
            T.let(
              :x_write_unconfirmed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_ACCOUNT_FEATURE_REQUIRED =
            T.let(
              :x_account_feature_required,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_ACCOUNT_PROTECTED =
            T.let(
              :x_account_protected,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_ACCOUNT_SUSPENDED =
            T.let(
              :x_account_suspended,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_API_RATE_LIMITED =
            T.let(
              :x_api_rate_limited,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_API_UNAVAILABLE =
            T.let(
              :x_api_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_API_UNAUTHORIZED =
            T.let(
              :x_api_unauthorized,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_AUTH_FAILURE =
            T.let(
              :x_auth_failure,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_CONTENT_TOO_LONG =
            T.let(
              :x_content_too_long,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_DAILY_LIMIT =
            T.let(
              :x_daily_limit,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_DM_NOT_ALLOWED =
            T.let(
              :x_dm_not_allowed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_DUPLICATE_ACTION =
            T.let(
              :x_duplicate_action,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_AUTH_FAILED =
            T.let(
              :x_login_auth_failed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_CHALLENGE =
            T.let(
              :x_login_challenge,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_DENIED =
            T.let(
              :x_login_denied,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_FAILED =
            T.let(
              :x_login_failed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_PROXY_ERROR =
            T.let(
              :x_login_proxy_error,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_RATE_LIMITED =
            T.let(
              :x_login_rate_limited,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_SERVICE_UNAVAILABLE =
            T.let(
              :x_login_service_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_LOGIN_SUSPENDED =
            T.let(
              :x_login_suspended,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_RATE_LIMITED =
            T.let(
              :x_rate_limited,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_REJECTED =
            T.let(
              :x_rejected,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_TARGET_NOT_FOUND =
            T.let(
              :x_target_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_TRANSIENT_ERROR =
            T.let(
              :x_transient_error,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_USER_LOOKUP_FAILED =
            T.let(
              :x_user_lookup_failed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_WRITE_AMBIGUOUS =
            T.let(
              :x_write_ambiguous,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_WRITE_FAILED =
            T.let(
              :x_write_failed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_ACCOUNT_CONNECT_PERMISSION_REQUIRED =
            T.let(
              :x_account_connect_permission_required,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_ACCOUNT_MISMATCH =
            T.let(
              :x_account_mismatch,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          API_KEY_EXPIRED =
            T.let(
              :api_key_expired,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          API_KEY_PAUSED =
            T.let(
              :api_key_paused,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          API_KEY_BUDGET_REACHED =
            T.let(
              :api_key_budget_reached,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          API_KEY_REVOKED =
            T.let(
              :api_key_revoked,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          IP_NOT_ALLOWED =
            T.let(
              :ip_not_allowed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          CLOSED =
            T.let(
              :closed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_MEDIA_URL =
            T.let(
              :invalid_media_url,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_MESSAGE_ID =
            T.let(
              :invalid_message_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INSUFFICIENT_SCOPE =
            T.let(
              :insufficient_scope,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          JOB_NOT_FOUND =
            T.let(
              :job_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MEDIA_NOT_UPLOADED =
            T.let(
              :media_not_uploaded,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MEDIA_TOO_LARGE =
            T.let(
              :media_too_large,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MEDIA_UNAVAILABLE =
            T.let(
              :media_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_USERNAME_TAKEN =
            T.let(
              :x_username_taken,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          EXTRACTION_TERMINAL =
            T.let(
              :extraction_terminal,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          POST_UNAVAILABLE =
            T.let(
              :post_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          PRICE_CHANGED =
            T.let(
              :price_changed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SESSION_REQUIRED =
            T.let(
              :session_required,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          BOOKMARK_FOLDERS_UNAVAILABLE =
            T.let(
              :bookmark_folders_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          BROADCAST_NOT_FOUND =
            T.let(
              :broadcast_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          CONTRIBUTOR_NOT_FOUND =
            T.let(
              :contributor_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          CURSOR_ACCOUNT_UNAVAILABLE =
            T.let(
              :cursor_account_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          DRAW_TOO_LARGE =
            T.let(
              :draw_too_large,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          EXPIRED =
            T.let(
              :expired,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          IDEMPOTENCY_IN_PROGRESS =
            T.let(
              :idempotency_in_progress,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_BROADCAST_ID =
            T.let(
              :invalid_broadcast_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_COMMUNITY_TOPIC =
            T.let(
              :invalid_community_topic,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_CONTRIBUTOR_ALIAS =
            T.let(
              :invalid_contributor_alias,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_CURSOR =
            T.let(
              :invalid_cursor,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_JOB_FILTER =
            T.let(
              :invalid_job_filter,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_JOB_ID =
            T.let(
              :invalid_job_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_NEWS_ID =
            T.let(
              :invalid_news_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          INVALID_SPACE_ID =
            T.let(
              :invalid_space_id,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          LIKES_UNAVAILABLE =
            T.let(
              :likes_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          LIST_NOT_FOUND =
            T.let(
              :list_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          MISSING_URL =
            T.let(
              :missing_url,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          NEWS_NOT_FOUND =
            T.let(
              :news_not_found,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          PAGINATION_STALLED =
            T.let(
              :pagination_stalled,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          REPLAY_UNAVAILABLE =
            T.let(
              :replay_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          RETWEETERS_INCOMPLETE =
            T.let(
              :retweeters_incomplete,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SEARCH_UNAVAILABLE =
            T.let(
              :search_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SPACE_CANCELED =
            T.let(
              :space_canceled,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          SPACE_NOT_ENDED =
            T.let(
              :space_not_ended,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          TELEGRAM_UNAVAILABLE =
            T.let(
              :telegram_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          TOO_MANY_STREAMS =
            T.let(
              :too_many_streams,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          TOPUP_IN_PROGRESS =
            T.let(
              :topup_in_progress,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          UNSUPPORTED_CURSOR_PARAMETER =
            T.let(
              :unsupported_cursor_parameter,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          UNSUPPORTED_MEDIA_COMBINATION =
            T.let(
              :unsupported_media_combination,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_AUTOMATION_REFUSED =
            T.let(
              :x_automation_refused,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_COMMUNITY_CREATION_CLOSED =
            T.let(
              :x_community_creation_closed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_COMMUNITY_NOT_JOINED =
            T.let(
              :x_community_not_joined,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_COMMUNITY_NOT_SELECTABLE =
            T.let(
              :x_community_not_selectable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_COMMUNITY_POST_PUBLIC =
            T.let(
              :x_community_post_public,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_COMMUNITY_POST_REMOVED =
            T.let(
              :x_community_post_removed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_DM_NOT_DELETED =
            T.let(
              :x_dm_not_deleted,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_DM_NOT_SENT =
            T.let(
              :x_dm_not_sent,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_IMAGE_INVALID =
            T.let(
              :x_image_invalid,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_MEDIA_REJECTED =
            T.let(
              :x_media_rejected,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_POST_NOT_SENT =
            T.let(
              :x_post_not_sent,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_REPLY_NOT_ALLOWED =
            T.let(
              :x_reply_not_allowed,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_REPLY_TARGET_UNAVAILABLE =
            T.let(
              :x_reply_target_unavailable,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_VIDEO_TOO_LARGE =
            T.let(
              :x_video_too_large,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )
          X_VIDEO_TOO_LONG =
            T.let(
              :x_video_too_long,
              XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                XTwitterScraper::Error::Error::LegacyErrorCode::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class StructuredError < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Error::Error::StructuredError,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig do
            returns(
              XTwitterScraper::Error::Error::StructuredError::Code::OrSymbol
            )
          end
          attr_accessor :code

          sig { returns(String) }
          attr_accessor :message

          sig do
            returns(
              XTwitterScraper::Error::Error::StructuredError::Type::OrSymbol
            )
          end
          attr_accessor :type

          sig { returns(T.nilable(String)) }
          attr_reader :reason

          sig { params(reason: String).void }
          attr_writer :reason

          sig { returns(T.nilable(String)) }
          attr_reader :next_step

          sig { params(next_step: String).void }
          attr_writer :next_step

          sig do
            params(
              code:
                XTwitterScraper::Error::Error::StructuredError::Code::OrSymbol,
              message: String,
              type:
                XTwitterScraper::Error::Error::StructuredError::Type::OrSymbol,
              reason: String,
              next_step: String
            ).returns(T.attached_class)
          end
          def self.new(code:, message:, type:, reason: nil, next_step: nil)
          end

          sig do
            override.returns(
              {
                code:
                  XTwitterScraper::Error::Error::StructuredError::Code::OrSymbol,
                message: String,
                type:
                  XTwitterScraper::Error::Error::StructuredError::Type::OrSymbol,
                reason: String,
                next_step: String
              }
            )
          end
          def to_hash
          end

          module Code
            extend XTwitterScraper::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  XTwitterScraper::Error::Error::StructuredError::Code
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            INTERNAL_ERROR =
              T.let(
                :internal_error,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            ACCOUNT_ALREADY_CONNECTED =
              T.let(
                :account_already_connected,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            ACCOUNT_NEEDS_REAUTH =
              T.let(
                :account_needs_reauth,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            ACCOUNT_NOT_FOUND =
              T.let(
                :account_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            ACCOUNT_REQUIRED =
              T.let(
                :account_required,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            ACCOUNT_RESTRICTED =
              T.let(
                :account_restricted,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            API_KEY_LIMIT_REACHED =
              T.let(
                :api_key_limit_reached,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            ARTICLE_NOT_FOUND =
              T.let(
                :article_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            DM_NOT_PERMITTED =
              T.let(
                :dm_not_permitted,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_FORMAT =
              T.let(
                :invalid_format,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_ID =
              T.let(
                :invalid_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_INPUT =
              T.let(
                :invalid_input,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_PARAMS =
              T.let(
                :invalid_params,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_TOOL_TYPE =
              T.let(
                :invalid_tool_type,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_TWEET_ID =
              T.let(
                :invalid_tweet_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_TWEET_URL =
              T.let(
                :invalid_tweet_url,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_USER_ID =
              T.let(
                :invalid_user_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_USER_IDS =
              T.let(
                :invalid_user_ids,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_USERNAME =
              T.let(
                :invalid_username,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_JSON =
              T.let(
                :invalid_json,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_LANGUAGE =
              T.let(
                :invalid_language,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_LEAGUE =
              T.let(
                :invalid_league,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_GAME_ID =
              T.let(
                :invalid_game_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            UNSUPPORTED_LEAGUE =
              T.let(
                :unsupported_league,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            GAME_NOT_FOUND =
              T.let(
                :game_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INSUFFICIENT_CREDITS =
              T.let(
                :insufficient_credits,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            LOGIN_COOLDOWN =
              T.let(
                :login_cooldown,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            LOGIN_FAILED =
              T.let(
                :login_failed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MEDIA_DOWNLOAD_FAILED =
              T.let(
                :media_download_failed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MISSING_PARAMS =
              T.let(
                :missing_params,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MISSING_QUERY =
              T.let(
                :missing_query,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MONITOR_ALREADY_EXISTS =
              T.let(
                :monitor_already_exists,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MONITOR_PROFILE_UNAVAILABLE =
              T.let(
                :monitor_profile_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            NO_MEDIA =
              T.let(
                :no_media,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            NO_CREDITS =
              T.let(
                :no_credits,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            NO_SUBSCRIPTION =
              T.let(
                :no_subscription,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            NOT_FOUND =
              T.let(
                :not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            PAYMENT_FAILED =
              T.let(
                :payment_failed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            RATE_LIMIT_EXCEEDED =
              T.let(
                :rate_limit_exceeded,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SERVICE_UNAVAILABLE =
              T.let(
                :service_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            STYLE_NOT_FOUND =
              T.let(
                :style_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SUBSCRIPTION_INACTIVE =
              T.let(
                :subscription_inactive,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            TWEET_NOT_FOUND =
              T.let(
                :tweet_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            UNAUTHENTICATED =
              T.let(
                :unauthenticated,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            UNSUPPORTED_FIELD =
              T.let(
                :unsupported_field,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            USER_NOT_FOUND =
              T.let(
                :user_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            BODY_TOO_LARGE =
              T.let(
                :body_too_large,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            CHECKOUT_UNAVAILABLE =
              T.let(
                :checkout_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            CONNECTION_CHALLENGE_EXPIRED =
              T.let(
                :connection_challenge_expired,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            CONNECTION_CHALLENGE_INACTIVE =
              T.let(
                :connection_challenge_inactive,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            COVERAGE_CURSOR_GONE =
              T.let(
                :coverage_cursor_gone,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            COVERAGE_CURSOR_UNAVAILABLE =
              T.let(
                :coverage_cursor_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            DRAFT_NOT_FOUND =
              T.let(
                :draft_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            FAVORITERS_UNAVAILABLE =
              T.let(
                :favoriters_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            FORBIDDEN =
              T.let(
                :forbidden,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            GUEST_WALLET_UNAVAILABLE =
              T.let(
                :guest_wallet_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            GUEST_WALLETS_DISABLED =
              T.let(
                :guest_wallets_disabled,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            GUEST_WALLETS_UNAVAILABLE =
              T.let(
                :guest_wallets_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            IDEMPOTENCY_CONFLICT =
              T.let(
                :idempotency_conflict,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            IDEMPOTENCY_KEY_CONFLICT =
              T.let(
                :idempotency_key_conflict,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_COMMUNITY_ID =
              T.let(
                :invalid_community_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_COMPLETE_REPLIES_REQUEST =
              T.let(
                :invalid_complete_replies_request,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_COVERAGE_CURSOR =
              T.let(
                :invalid_coverage_cursor,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_COVERAGE_REQUEST =
              T.let(
                :invalid_coverage_request,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_IDEMPOTENCY_KEY =
              T.let(
                :invalid_idempotency_key,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_LIST_ID =
              T.let(
                :invalid_list_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_OUTPUT_OPTIONS =
              T.let(
                :invalid_output_options,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_PAYMENT_AMOUNT =
              T.let(
                :invalid_payment_amount,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_RANGE =
              T.let(
                :invalid_range,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_REPLY_OPTIONS =
              T.let(
                :invalid_reply_options,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            LOGIN_RATE_LIMITED =
              T.let(
                :login_rate_limited,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            LOGIN_SERVICE_UNAVAILABLE =
              T.let(
                :login_service_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MISSING_IDEMPOTENCY_KEY =
              T.let(
                :missing_idempotency_key,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MISSING_IDS =
              T.let(
                :missing_ids,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            NO_CACHED_STYLE =
              T.let(
                :no_cached_style,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            PASSKEY_REQUIRED =
              T.let(
                :passkey_required,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            RATE_LIMITED =
              T.let(
                :rate_limited,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            READ_REQUEST_TIMEOUT =
              T.let(
                :read_request_timeout,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            REPLIES_INCOMPLETE =
              T.let(
                :replies_incomplete,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SUPPORT_MEDIA_RATE_LIMIT =
              T.let(
                :support_media_rate_limit,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SUPPORT_REQUEST_RATE_LIMIT =
              T.let(
                :support_request_rate_limit,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            TOO_MANY_IDS =
              T.let(
                :too_many_ids,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            TOO_MANY_TWEETS =
              T.let(
                :too_many_tweets,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            UNKNOWN_FIELD =
              T.let(
                :unknown_field,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            UNSUPPORTED_MEDIA_TYPE =
              T.let(
                :unsupported_media_type,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            WEBHOOK_INACTIVE =
              T.let(
                :webhook_inactive,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            WRITE_TRACKING_UNAVAILABLE =
              T.let(
                :write_tracking_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_WRITE_UNCONFIRMED =
              T.let(
                :x_write_unconfirmed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_ACCOUNT_FEATURE_REQUIRED =
              T.let(
                :x_account_feature_required,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_ACCOUNT_PROTECTED =
              T.let(
                :x_account_protected,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_ACCOUNT_SUSPENDED =
              T.let(
                :x_account_suspended,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_API_RATE_LIMITED =
              T.let(
                :x_api_rate_limited,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_API_UNAVAILABLE =
              T.let(
                :x_api_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_API_UNAUTHORIZED =
              T.let(
                :x_api_unauthorized,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_AUTH_FAILURE =
              T.let(
                :x_auth_failure,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_CONTENT_TOO_LONG =
              T.let(
                :x_content_too_long,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_DAILY_LIMIT =
              T.let(
                :x_daily_limit,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_DM_NOT_ALLOWED =
              T.let(
                :x_dm_not_allowed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_DUPLICATE_ACTION =
              T.let(
                :x_duplicate_action,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_AUTH_FAILED =
              T.let(
                :x_login_auth_failed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_CHALLENGE =
              T.let(
                :x_login_challenge,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_DENIED =
              T.let(
                :x_login_denied,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_FAILED =
              T.let(
                :x_login_failed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_PROXY_ERROR =
              T.let(
                :x_login_proxy_error,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_RATE_LIMITED =
              T.let(
                :x_login_rate_limited,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_SERVICE_UNAVAILABLE =
              T.let(
                :x_login_service_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_LOGIN_SUSPENDED =
              T.let(
                :x_login_suspended,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_RATE_LIMITED =
              T.let(
                :x_rate_limited,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_REJECTED =
              T.let(
                :x_rejected,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_TARGET_NOT_FOUND =
              T.let(
                :x_target_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_TRANSIENT_ERROR =
              T.let(
                :x_transient_error,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_USER_LOOKUP_FAILED =
              T.let(
                :x_user_lookup_failed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_WRITE_AMBIGUOUS =
              T.let(
                :x_write_ambiguous,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_WRITE_FAILED =
              T.let(
                :x_write_failed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_ACCOUNT_CONNECT_PERMISSION_REQUIRED =
              T.let(
                :x_account_connect_permission_required,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_ACCOUNT_MISMATCH =
              T.let(
                :x_account_mismatch,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            API_KEY_EXPIRED =
              T.let(
                :api_key_expired,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            API_KEY_PAUSED =
              T.let(
                :api_key_paused,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            API_KEY_BUDGET_REACHED =
              T.let(
                :api_key_budget_reached,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            API_KEY_REVOKED =
              T.let(
                :api_key_revoked,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            IP_NOT_ALLOWED =
              T.let(
                :ip_not_allowed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            CLOSED =
              T.let(
                :closed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_MEDIA_URL =
              T.let(
                :invalid_media_url,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_MESSAGE_ID =
              T.let(
                :invalid_message_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INSUFFICIENT_SCOPE =
              T.let(
                :insufficient_scope,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            JOB_NOT_FOUND =
              T.let(
                :job_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MEDIA_NOT_UPLOADED =
              T.let(
                :media_not_uploaded,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MEDIA_TOO_LARGE =
              T.let(
                :media_too_large,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MEDIA_UNAVAILABLE =
              T.let(
                :media_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_USERNAME_TAKEN =
              T.let(
                :x_username_taken,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            EXTRACTION_TERMINAL =
              T.let(
                :extraction_terminal,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            POST_UNAVAILABLE =
              T.let(
                :post_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            PRICE_CHANGED =
              T.let(
                :price_changed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SESSION_REQUIRED =
              T.let(
                :session_required,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            BOOKMARK_FOLDERS_UNAVAILABLE =
              T.let(
                :bookmark_folders_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            BROADCAST_NOT_FOUND =
              T.let(
                :broadcast_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            CONTRIBUTOR_NOT_FOUND =
              T.let(
                :contributor_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            CURSOR_ACCOUNT_UNAVAILABLE =
              T.let(
                :cursor_account_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            DRAW_TOO_LARGE =
              T.let(
                :draw_too_large,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :expired,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            IDEMPOTENCY_IN_PROGRESS =
              T.let(
                :idempotency_in_progress,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_BROADCAST_ID =
              T.let(
                :invalid_broadcast_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_COMMUNITY_TOPIC =
              T.let(
                :invalid_community_topic,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_CONTRIBUTOR_ALIAS =
              T.let(
                :invalid_contributor_alias,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_CURSOR =
              T.let(
                :invalid_cursor,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_JOB_FILTER =
              T.let(
                :invalid_job_filter,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_JOB_ID =
              T.let(
                :invalid_job_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_NEWS_ID =
              T.let(
                :invalid_news_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            INVALID_SPACE_ID =
              T.let(
                :invalid_space_id,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            LIKES_UNAVAILABLE =
              T.let(
                :likes_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            LIST_NOT_FOUND =
              T.let(
                :list_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            MISSING_URL =
              T.let(
                :missing_url,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            NEWS_NOT_FOUND =
              T.let(
                :news_not_found,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            PAGINATION_STALLED =
              T.let(
                :pagination_stalled,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            REPLAY_UNAVAILABLE =
              T.let(
                :replay_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            RETWEETERS_INCOMPLETE =
              T.let(
                :retweeters_incomplete,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SEARCH_UNAVAILABLE =
              T.let(
                :search_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SPACE_CANCELED =
              T.let(
                :space_canceled,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            SPACE_NOT_ENDED =
              T.let(
                :space_not_ended,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            TELEGRAM_UNAVAILABLE =
              T.let(
                :telegram_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            TOO_MANY_STREAMS =
              T.let(
                :too_many_streams,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            TOPUP_IN_PROGRESS =
              T.let(
                :topup_in_progress,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            UNSUPPORTED_CURSOR_PARAMETER =
              T.let(
                :unsupported_cursor_parameter,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            UNSUPPORTED_MEDIA_COMBINATION =
              T.let(
                :unsupported_media_combination,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_AUTOMATION_REFUSED =
              T.let(
                :x_automation_refused,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_COMMUNITY_CREATION_CLOSED =
              T.let(
                :x_community_creation_closed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_COMMUNITY_NOT_JOINED =
              T.let(
                :x_community_not_joined,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_COMMUNITY_NOT_SELECTABLE =
              T.let(
                :x_community_not_selectable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_COMMUNITY_POST_PUBLIC =
              T.let(
                :x_community_post_public,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_COMMUNITY_POST_REMOVED =
              T.let(
                :x_community_post_removed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_DM_NOT_DELETED =
              T.let(
                :x_dm_not_deleted,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_DM_NOT_SENT =
              T.let(
                :x_dm_not_sent,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_IMAGE_INVALID =
              T.let(
                :x_image_invalid,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_MEDIA_REJECTED =
              T.let(
                :x_media_rejected,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_POST_NOT_SENT =
              T.let(
                :x_post_not_sent,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_REPLY_NOT_ALLOWED =
              T.let(
                :x_reply_not_allowed,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_REPLY_TARGET_UNAVAILABLE =
              T.let(
                :x_reply_target_unavailable,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_VIDEO_TOO_LARGE =
              T.let(
                :x_video_too_large,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )
            X_VIDEO_TOO_LONG =
              T.let(
                :x_video_too_long,
                XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::Error::Error::StructuredError::Code::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Type
            extend XTwitterScraper::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  XTwitterScraper::Error::Error::StructuredError::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            API_ERROR =
              T.let(
                :api_error,
                XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
              )
            AUTHENTICATION_ERROR =
              T.let(
                :authentication_error,
                XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
              )
            BILLING_ERROR =
              T.let(
                :billing_error,
                XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
              )
            DEPENDENCY_ERROR =
              T.let(
                :dependency_error,
                XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
              )
            INVALID_REQUEST_ERROR =
              T.let(
                :invalid_request_error,
                XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
              )
            PERMISSION_ERROR =
              T.let(
                :permission_error,
                XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
              )
            RATE_LIMIT_ERROR =
              T.let(
                :rate_limit_error,
                XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::Error::Error::StructuredError::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        sig do
          override.returns(T::Array[XTwitterScraper::Error::Error::Variants])
        end
        def self.variants
        end
      end
    end
  end
end
