# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    class Error < XTwitterScraper::Internal::Type::BaseModel
      # @!attribute error
      #
      #   @return [Symbol, XTwitterScraper::Models::Error::Error::LegacyErrorCode, XTwitterScraper::Models::Error::Error::StructuredError]
      required :error, union: -> { XTwitterScraper::Error::Error }

      # @!attribute message
      #   Human-readable error guidance.
      #
      #   @return [String, nil]
      optional :message, String

      # @!attribute parameter
      #
      #   @return [String, nil]
      optional :parameter, String

      # @!attribute required
      #
      #   @return [Array<String>, nil]
      optional :required, -> { XTwitterScraper::Internal::Type::ArrayOf[String] }

      # @!attribute required_permission
      #
      #   @return [Symbol, nil]
      optional :required_permission, const: :connectsXAccounts, api_name: :requiredPermission

      # @!attribute required_scope
      #
      #   @return [Symbol, nil]
      optional :required_scope, enum: -> { XTwitterScraper::Error::RequiredScope }, api_name: :requiredScope

      # @!attribute allowed_fields
      #
      #   @return [Array<String>, nil]
      optional :allowed_fields,
               -> { XTwitterScraper::Internal::Type::ArrayOf[String] },
               api_name: :allowedFields

      # @!attribute field_errors
      #
      #   @return [Array<XTwitterScraper::Models::Error::FieldError>, nil]
      optional :field_errors, -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::Error::FieldError] }, api_name: :fieldErrors

      # @!attribute skipped
      #
      #   @return [Array<XTwitterScraper::Models::X::TweetListResponse::Skipped>, nil]
      optional :skipped, -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::X::TweetListResponse::Skipped] }

      # @!attribute reason
      #   Machine-readable reason for the error.
      #
      #   @return [String, nil]
      optional :reason, String

      # @!attribute retry_after
      #   Seconds until the next permitted request.
      #
      #   @return [Integer, nil]
      optional :retry_after, Integer, api_name: :retryAfter

      # @!attribute retry_after_ms
      #   Required wait in milliseconds.
      #
      #   @return [Integer, nil]
      optional :retry_after_ms, Integer, api_name: :retryAfterMs

      # @!attribute next_step
      #   What to do next. Every JSON error answer has one, except 499 when the caller
      #   already hung up. A temporary error says to wait, then send the same request
      #   again. Retry-After names the wait when sent. Any other error names the change it
      #   needs and says the same request fails the same way.
      #
      #   @return [String, nil]
      optional :next_step, String

      # @!method initialize(error:, message: nil, parameter: nil, required: nil, required_permission: nil, required_scope: nil, allowed_fields: nil, field_errors: nil, skipped: nil, reason: nil, retry_after: nil, retry_after_ms: nil, next_step: nil)
      #   Error response. Default v1 returns a legacy string error code. Send
      #   `xquik-api-contract: 2026-04-29` to receive the structured best-practice error
      #   object.
      #
      #   @param error [Symbol, XTwitterScraper::Models::Error::Error::LegacyErrorCode, XTwitterScraper::Models::Error::Error::StructuredError]
      #
      #   @param message [String] Human-readable error guidance.
      #
      #   @param parameter [String]
      #   @param required [Array<String>]
      #   @param required_permission [Symbol]
      #   @param required_scope [Symbol]
      #   @param allowed_fields [Array<String>]
      #   @param field_errors [Array<XTwitterScraper::Models::Error::FieldError>]
      #   @param skipped [Array<XTwitterScraper::Models::X::TweetListResponse::Skipped>]
      #   @param reason [String] Machine-readable reason for the error.
      #
      #   @param retry_after [Integer] Seconds until the next permitted request.
      #
      #   @param retry_after_ms [Integer] Required wait in milliseconds.
      #
      #   @param next_step [String] What to do next. Every JSON error answer has one, except 499 when the caller already hung up. A temporary error says to wait, then send the same request again. Retry-After names the wait when sent. Any other error names the change it needs and says the same request fails the same way.

      module RequiredScope
        extend XTwitterScraper::Internal::Type::Enum

        WRITE = :write
        MONITORS = :monitors
        EXPORTS = :exports
        BILLING = :billing
        FULL = :full
      end

      class FieldError < XTwitterScraper::Internal::Type::BaseModel
        required :code, const: :unknown_field
        required :field, String
        required :message, String
        required :path, enum: -> { XTwitterScraper::Error::FieldError::Path }
        optional :suggestion, String

        module Path
          extend XTwitterScraper::Internal::Type::Enum

          FIELDS = :"query.fields"
          OMIT = :"query.omit"
        end
      end

      # @see XTwitterScraper::Models::Error#error
      module Error
        extend XTwitterScraper::Internal::Type::Union

        variant enum: -> { XTwitterScraper::Error::Error::LegacyErrorCode }

        variant -> { XTwitterScraper::Error::Error::StructuredError }

        module LegacyErrorCode
          extend XTwitterScraper::Internal::Type::Enum

          INTERNAL_ERROR = :internal_error
          ACCOUNT_ALREADY_CONNECTED = :account_already_connected
          ACCOUNT_NEEDS_REAUTH = :account_needs_reauth
          ACCOUNT_NOT_FOUND = :account_not_found
          ACCOUNT_REQUIRED = :account_required
          ACCOUNT_RESTRICTED = :account_restricted
          API_KEY_LIMIT_REACHED = :api_key_limit_reached
          ARTICLE_NOT_FOUND = :article_not_found
          DM_NOT_PERMITTED = :dm_not_permitted
          INVALID_FORMAT = :invalid_format
          INVALID_ID = :invalid_id
          INVALID_INPUT = :invalid_input
          INVALID_PARAMS = :invalid_params
          INVALID_TOOL_TYPE = :invalid_tool_type
          INVALID_TWEET_ID = :invalid_tweet_id
          INVALID_TWEET_URL = :invalid_tweet_url
          INVALID_USER_ID = :invalid_user_id
          INVALID_USER_IDS = :invalid_user_ids
          INVALID_USERNAME = :invalid_username
          INVALID_JSON = :invalid_json
          INVALID_LANGUAGE = :invalid_language
          INVALID_LEAGUE = :invalid_league
          INVALID_GAME_ID = :invalid_game_id
          UNSUPPORTED_LEAGUE = :unsupported_league
          GAME_NOT_FOUND = :game_not_found
          INSUFFICIENT_CREDITS = :insufficient_credits
          LOGIN_COOLDOWN = :login_cooldown
          LOGIN_FAILED = :login_failed
          MEDIA_DOWNLOAD_FAILED = :media_download_failed
          MISSING_PARAMS = :missing_params
          MISSING_QUERY = :missing_query
          MONITOR_ALREADY_EXISTS = :monitor_already_exists
          MONITOR_PROFILE_UNAVAILABLE = :monitor_profile_unavailable
          NO_MEDIA = :no_media
          NO_CREDITS = :no_credits
          NO_SUBSCRIPTION = :no_subscription
          NOT_FOUND = :not_found
          PAYMENT_FAILED = :payment_failed
          RATE_LIMIT_EXCEEDED = :rate_limit_exceeded
          SERVICE_UNAVAILABLE = :service_unavailable
          STYLE_NOT_FOUND = :style_not_found
          SUBSCRIPTION_INACTIVE = :subscription_inactive
          TWEET_NOT_FOUND = :tweet_not_found
          UNAUTHENTICATED = :unauthenticated
          UNSUPPORTED_FIELD = :unsupported_field
          USER_NOT_FOUND = :user_not_found
          BODY_TOO_LARGE = :body_too_large
          CHECKOUT_UNAVAILABLE = :checkout_unavailable
          CONNECTION_CHALLENGE_EXPIRED = :connection_challenge_expired
          CONNECTION_CHALLENGE_INACTIVE = :connection_challenge_inactive
          COVERAGE_CURSOR_GONE = :coverage_cursor_gone
          COVERAGE_CURSOR_UNAVAILABLE = :coverage_cursor_unavailable
          DRAFT_NOT_FOUND = :draft_not_found
          FAVORITERS_UNAVAILABLE = :favoriters_unavailable
          FORBIDDEN = :forbidden
          GUEST_WALLET_UNAVAILABLE = :guest_wallet_unavailable
          GUEST_WALLETS_DISABLED = :guest_wallets_disabled
          GUEST_WALLETS_UNAVAILABLE = :guest_wallets_unavailable
          IDEMPOTENCY_CONFLICT = :idempotency_conflict
          IDEMPOTENCY_KEY_CONFLICT = :idempotency_key_conflict
          INVALID_COMMUNITY_ID = :invalid_community_id
          INVALID_COMPLETE_REPLIES_REQUEST = :invalid_complete_replies_request
          INVALID_COVERAGE_CURSOR = :invalid_coverage_cursor
          INVALID_COVERAGE_REQUEST = :invalid_coverage_request
          INVALID_IDEMPOTENCY_KEY = :invalid_idempotency_key
          INVALID_LIST_ID = :invalid_list_id
          INVALID_OUTPUT_OPTIONS = :invalid_output_options
          INVALID_PAYMENT_AMOUNT = :invalid_payment_amount
          INVALID_RANGE = :invalid_range
          INVALID_REPLY_OPTIONS = :invalid_reply_options
          LOGIN_RATE_LIMITED = :login_rate_limited
          LOGIN_SERVICE_UNAVAILABLE = :login_service_unavailable
          MISSING_IDEMPOTENCY_KEY = :missing_idempotency_key
          MISSING_IDS = :missing_ids
          NO_CACHED_STYLE = :no_cached_style
          PASSKEY_REQUIRED = :passkey_required
          RATE_LIMITED = :rate_limited
          READ_REQUEST_TIMEOUT = :read_request_timeout
          REPLIES_INCOMPLETE = :replies_incomplete
          SUPPORT_MEDIA_RATE_LIMIT = :support_media_rate_limit
          SUPPORT_REQUEST_RATE_LIMIT = :support_request_rate_limit
          TOO_MANY_IDS = :too_many_ids
          TOO_MANY_TWEETS = :too_many_tweets
          UNKNOWN_FIELD = :unknown_field
          UNSUPPORTED_MEDIA_TYPE = :unsupported_media_type
          WEBHOOK_INACTIVE = :webhook_inactive
          WRITE_TRACKING_UNAVAILABLE = :write_tracking_unavailable
          X_WRITE_UNCONFIRMED = :x_write_unconfirmed
          X_ACCOUNT_FEATURE_REQUIRED = :x_account_feature_required
          X_ACCOUNT_PROTECTED = :x_account_protected
          X_ACCOUNT_SUSPENDED = :x_account_suspended
          X_API_RATE_LIMITED = :x_api_rate_limited
          X_API_UNAVAILABLE = :x_api_unavailable
          X_API_UNAUTHORIZED = :x_api_unauthorized
          X_AUTH_FAILURE = :x_auth_failure
          X_CONTENT_TOO_LONG = :x_content_too_long
          X_DAILY_LIMIT = :x_daily_limit
          X_DM_NOT_ALLOWED = :x_dm_not_allowed
          X_DUPLICATE_ACTION = :x_duplicate_action
          X_LOGIN_AUTH_FAILED = :x_login_auth_failed
          X_LOGIN_CHALLENGE = :x_login_challenge
          X_LOGIN_DENIED = :x_login_denied
          X_LOGIN_FAILED = :x_login_failed
          X_LOGIN_PROXY_ERROR = :x_login_proxy_error
          X_LOGIN_RATE_LIMITED = :x_login_rate_limited
          X_LOGIN_SERVICE_UNAVAILABLE = :x_login_service_unavailable
          X_LOGIN_SUSPENDED = :x_login_suspended
          X_RATE_LIMITED = :x_rate_limited
          X_REJECTED = :x_rejected
          X_TARGET_NOT_FOUND = :x_target_not_found
          X_TRANSIENT_ERROR = :x_transient_error
          X_USER_LOOKUP_FAILED = :x_user_lookup_failed
          X_WRITE_AMBIGUOUS = :x_write_ambiguous
          X_WRITE_FAILED = :x_write_failed
          X_ACCOUNT_CONNECT_PERMISSION_REQUIRED = :x_account_connect_permission_required
          X_ACCOUNT_MISMATCH = :x_account_mismatch
          API_KEY_EXPIRED = :api_key_expired
          API_KEY_PAUSED = :api_key_paused
          API_KEY_BUDGET_REACHED = :api_key_budget_reached
          API_KEY_REVOKED = :api_key_revoked
          IP_NOT_ALLOWED = :ip_not_allowed
          CLOSED = :closed
          INVALID_MEDIA_URL = :invalid_media_url
          INVALID_MESSAGE_ID = :invalid_message_id
          INSUFFICIENT_SCOPE = :insufficient_scope
          JOB_NOT_FOUND = :job_not_found
          MEDIA_NOT_UPLOADED = :media_not_uploaded
          MEDIA_TOO_LARGE = :media_too_large
          MEDIA_UNAVAILABLE = :media_unavailable
          X_USERNAME_TAKEN = :x_username_taken
          EXTRACTION_TERMINAL = :extraction_terminal
          POST_UNAVAILABLE = :post_unavailable
          PRICE_CHANGED = :price_changed
          SESSION_REQUIRED = :session_required
          BOOKMARK_FOLDERS_UNAVAILABLE = :bookmark_folders_unavailable
          BROADCAST_NOT_FOUND = :broadcast_not_found
          CONTRIBUTOR_NOT_FOUND = :contributor_not_found
          CURSOR_ACCOUNT_UNAVAILABLE = :cursor_account_unavailable
          DRAW_TOO_LARGE = :draw_too_large
          EXPIRED = :expired
          IDEMPOTENCY_IN_PROGRESS = :idempotency_in_progress
          INVALID_BROADCAST_ID = :invalid_broadcast_id
          INVALID_COMMUNITY_TOPIC = :invalid_community_topic
          INVALID_CONTRIBUTOR_ALIAS = :invalid_contributor_alias
          INVALID_CURSOR = :invalid_cursor
          INVALID_JOB_FILTER = :invalid_job_filter
          INVALID_JOB_ID = :invalid_job_id
          INVALID_NEWS_ID = :invalid_news_id
          INVALID_SPACE_ID = :invalid_space_id
          LIKES_UNAVAILABLE = :likes_unavailable
          LIST_NOT_FOUND = :list_not_found
          MISSING_URL = :missing_url
          NEWS_NOT_FOUND = :news_not_found
          PAGINATION_STALLED = :pagination_stalled
          REPLAY_UNAVAILABLE = :replay_unavailable
          RETWEETERS_INCOMPLETE = :retweeters_incomplete
          SEARCH_UNAVAILABLE = :search_unavailable
          SPACE_CANCELED = :space_canceled
          SPACE_NOT_ENDED = :space_not_ended
          TELEGRAM_UNAVAILABLE = :telegram_unavailable
          TOO_MANY_STREAMS = :too_many_streams
          TOPUP_IN_PROGRESS = :topup_in_progress
          UNSUPPORTED_CURSOR_PARAMETER = :unsupported_cursor_parameter
          UNSUPPORTED_MEDIA_COMBINATION = :unsupported_media_combination
          X_AUTOMATION_REFUSED = :x_automation_refused
          X_COMMUNITY_CREATION_CLOSED = :x_community_creation_closed
          X_COMMUNITY_NOT_JOINED = :x_community_not_joined
          X_COMMUNITY_NOT_SELECTABLE = :x_community_not_selectable
          X_COMMUNITY_POST_PUBLIC = :x_community_post_public
          X_COMMUNITY_POST_REMOVED = :x_community_post_removed
          X_DM_NOT_DELETED = :x_dm_not_deleted
          X_DM_NOT_SENT = :x_dm_not_sent
          X_IMAGE_INVALID = :x_image_invalid
          X_MEDIA_REJECTED = :x_media_rejected
          X_POST_NOT_SENT = :x_post_not_sent
          X_REPLY_NOT_ALLOWED = :x_reply_not_allowed
          X_REPLY_TARGET_UNAVAILABLE = :x_reply_target_unavailable
          X_VIDEO_TOO_LARGE = :x_video_too_large
          X_VIDEO_TOO_LONG = :x_video_too_long

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class StructuredError < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute code
          #
          #   @return [Symbol, XTwitterScraper::Models::Error::Error::StructuredError::Code]
          required :code, enum: -> { XTwitterScraper::Error::Error::StructuredError::Code }

          # @!attribute message
          #
          #   @return [String]
          required :message, String

          # @!attribute type
          #
          #   @return [Symbol, XTwitterScraper::Models::Error::Error::StructuredError::Type]
          required :type, enum: -> { XTwitterScraper::Error::Error::StructuredError::Type }

          optional :reason, String
          optional :next_step, String

          # @!method initialize(code:, message:, type:, reason: nil, next_step: nil)
          #   @param reason [String]
          #   @param next_step [String]
          #   @param code [Symbol, XTwitterScraper::Models::Error::Error::StructuredError::Code]
          #   @param message [String]
          #   @param type [Symbol, XTwitterScraper::Models::Error::Error::StructuredError::Type]

          # @see XTwitterScraper::Models::Error::Error::StructuredError#code
          module Code
            extend XTwitterScraper::Internal::Type::Enum

            INTERNAL_ERROR = :internal_error
            ACCOUNT_ALREADY_CONNECTED = :account_already_connected
            ACCOUNT_NEEDS_REAUTH = :account_needs_reauth
            ACCOUNT_NOT_FOUND = :account_not_found
            ACCOUNT_REQUIRED = :account_required
            ACCOUNT_RESTRICTED = :account_restricted
            API_KEY_LIMIT_REACHED = :api_key_limit_reached
            ARTICLE_NOT_FOUND = :article_not_found
            DM_NOT_PERMITTED = :dm_not_permitted
            INVALID_FORMAT = :invalid_format
            INVALID_ID = :invalid_id
            INVALID_INPUT = :invalid_input
            INVALID_PARAMS = :invalid_params
            INVALID_TOOL_TYPE = :invalid_tool_type
            INVALID_TWEET_ID = :invalid_tweet_id
            INVALID_TWEET_URL = :invalid_tweet_url
            INVALID_USER_ID = :invalid_user_id
            INVALID_USER_IDS = :invalid_user_ids
            INVALID_USERNAME = :invalid_username
            INVALID_JSON = :invalid_json
            INVALID_LANGUAGE = :invalid_language
            INVALID_LEAGUE = :invalid_league
            INVALID_GAME_ID = :invalid_game_id
            UNSUPPORTED_LEAGUE = :unsupported_league
            GAME_NOT_FOUND = :game_not_found
            INSUFFICIENT_CREDITS = :insufficient_credits
            LOGIN_COOLDOWN = :login_cooldown
            LOGIN_FAILED = :login_failed
            MEDIA_DOWNLOAD_FAILED = :media_download_failed
            MISSING_PARAMS = :missing_params
            MISSING_QUERY = :missing_query
            MONITOR_ALREADY_EXISTS = :monitor_already_exists
            MONITOR_PROFILE_UNAVAILABLE = :monitor_profile_unavailable
            NO_MEDIA = :no_media
            NO_CREDITS = :no_credits
            NO_SUBSCRIPTION = :no_subscription
            NOT_FOUND = :not_found
            PAYMENT_FAILED = :payment_failed
            RATE_LIMIT_EXCEEDED = :rate_limit_exceeded
            SERVICE_UNAVAILABLE = :service_unavailable
            STYLE_NOT_FOUND = :style_not_found
            SUBSCRIPTION_INACTIVE = :subscription_inactive
            TWEET_NOT_FOUND = :tweet_not_found
            UNAUTHENTICATED = :unauthenticated
            UNSUPPORTED_FIELD = :unsupported_field
            USER_NOT_FOUND = :user_not_found
            BODY_TOO_LARGE = :body_too_large
            CHECKOUT_UNAVAILABLE = :checkout_unavailable
            CONNECTION_CHALLENGE_EXPIRED = :connection_challenge_expired
            CONNECTION_CHALLENGE_INACTIVE = :connection_challenge_inactive
            COVERAGE_CURSOR_GONE = :coverage_cursor_gone
            COVERAGE_CURSOR_UNAVAILABLE = :coverage_cursor_unavailable
            DRAFT_NOT_FOUND = :draft_not_found
            FAVORITERS_UNAVAILABLE = :favoriters_unavailable
            FORBIDDEN = :forbidden
            GUEST_WALLET_UNAVAILABLE = :guest_wallet_unavailable
            GUEST_WALLETS_DISABLED = :guest_wallets_disabled
            GUEST_WALLETS_UNAVAILABLE = :guest_wallets_unavailable
            IDEMPOTENCY_CONFLICT = :idempotency_conflict
            IDEMPOTENCY_KEY_CONFLICT = :idempotency_key_conflict
            INVALID_COMMUNITY_ID = :invalid_community_id
            INVALID_COMPLETE_REPLIES_REQUEST = :invalid_complete_replies_request
            INVALID_COVERAGE_CURSOR = :invalid_coverage_cursor
            INVALID_COVERAGE_REQUEST = :invalid_coverage_request
            INVALID_IDEMPOTENCY_KEY = :invalid_idempotency_key
            INVALID_LIST_ID = :invalid_list_id
            INVALID_OUTPUT_OPTIONS = :invalid_output_options
            INVALID_PAYMENT_AMOUNT = :invalid_payment_amount
            INVALID_RANGE = :invalid_range
            INVALID_REPLY_OPTIONS = :invalid_reply_options
            LOGIN_RATE_LIMITED = :login_rate_limited
            LOGIN_SERVICE_UNAVAILABLE = :login_service_unavailable
            MISSING_IDEMPOTENCY_KEY = :missing_idempotency_key
            MISSING_IDS = :missing_ids
            NO_CACHED_STYLE = :no_cached_style
            PASSKEY_REQUIRED = :passkey_required
            RATE_LIMITED = :rate_limited
            READ_REQUEST_TIMEOUT = :read_request_timeout
            REPLIES_INCOMPLETE = :replies_incomplete
            SUPPORT_MEDIA_RATE_LIMIT = :support_media_rate_limit
            SUPPORT_REQUEST_RATE_LIMIT = :support_request_rate_limit
            TOO_MANY_IDS = :too_many_ids
            TOO_MANY_TWEETS = :too_many_tweets
            UNKNOWN_FIELD = :unknown_field
            UNSUPPORTED_MEDIA_TYPE = :unsupported_media_type
            WEBHOOK_INACTIVE = :webhook_inactive
            WRITE_TRACKING_UNAVAILABLE = :write_tracking_unavailable
            X_WRITE_UNCONFIRMED = :x_write_unconfirmed
            X_ACCOUNT_FEATURE_REQUIRED = :x_account_feature_required
            X_ACCOUNT_PROTECTED = :x_account_protected
            X_ACCOUNT_SUSPENDED = :x_account_suspended
            X_API_RATE_LIMITED = :x_api_rate_limited
            X_API_UNAVAILABLE = :x_api_unavailable
            X_API_UNAUTHORIZED = :x_api_unauthorized
            X_AUTH_FAILURE = :x_auth_failure
            X_CONTENT_TOO_LONG = :x_content_too_long
            X_DAILY_LIMIT = :x_daily_limit
            X_DM_NOT_ALLOWED = :x_dm_not_allowed
            X_DUPLICATE_ACTION = :x_duplicate_action
            X_LOGIN_AUTH_FAILED = :x_login_auth_failed
            X_LOGIN_CHALLENGE = :x_login_challenge
            X_LOGIN_DENIED = :x_login_denied
            X_LOGIN_FAILED = :x_login_failed
            X_LOGIN_PROXY_ERROR = :x_login_proxy_error
            X_LOGIN_RATE_LIMITED = :x_login_rate_limited
            X_LOGIN_SERVICE_UNAVAILABLE = :x_login_service_unavailable
            X_LOGIN_SUSPENDED = :x_login_suspended
            X_RATE_LIMITED = :x_rate_limited
            X_REJECTED = :x_rejected
            X_TARGET_NOT_FOUND = :x_target_not_found
            X_TRANSIENT_ERROR = :x_transient_error
            X_USER_LOOKUP_FAILED = :x_user_lookup_failed
            X_WRITE_AMBIGUOUS = :x_write_ambiguous
            X_WRITE_FAILED = :x_write_failed
            X_ACCOUNT_CONNECT_PERMISSION_REQUIRED = :x_account_connect_permission_required
            X_ACCOUNT_MISMATCH = :x_account_mismatch
            API_KEY_EXPIRED = :api_key_expired
            API_KEY_PAUSED = :api_key_paused
            API_KEY_BUDGET_REACHED = :api_key_budget_reached
            API_KEY_REVOKED = :api_key_revoked
            IP_NOT_ALLOWED = :ip_not_allowed
            CLOSED = :closed
            INVALID_MEDIA_URL = :invalid_media_url
            INVALID_MESSAGE_ID = :invalid_message_id
            INSUFFICIENT_SCOPE = :insufficient_scope
            JOB_NOT_FOUND = :job_not_found
            MEDIA_NOT_UPLOADED = :media_not_uploaded
            MEDIA_TOO_LARGE = :media_too_large
            MEDIA_UNAVAILABLE = :media_unavailable
            X_USERNAME_TAKEN = :x_username_taken
            EXTRACTION_TERMINAL = :extraction_terminal
            POST_UNAVAILABLE = :post_unavailable
            PRICE_CHANGED = :price_changed
            SESSION_REQUIRED = :session_required
            BOOKMARK_FOLDERS_UNAVAILABLE = :bookmark_folders_unavailable
            BROADCAST_NOT_FOUND = :broadcast_not_found
            CONTRIBUTOR_NOT_FOUND = :contributor_not_found
            CURSOR_ACCOUNT_UNAVAILABLE = :cursor_account_unavailable
            DRAW_TOO_LARGE = :draw_too_large
            EXPIRED = :expired
            IDEMPOTENCY_IN_PROGRESS = :idempotency_in_progress
            INVALID_BROADCAST_ID = :invalid_broadcast_id
            INVALID_COMMUNITY_TOPIC = :invalid_community_topic
            INVALID_CONTRIBUTOR_ALIAS = :invalid_contributor_alias
            INVALID_CURSOR = :invalid_cursor
            INVALID_JOB_FILTER = :invalid_job_filter
            INVALID_JOB_ID = :invalid_job_id
            INVALID_NEWS_ID = :invalid_news_id
            INVALID_SPACE_ID = :invalid_space_id
            LIKES_UNAVAILABLE = :likes_unavailable
            LIST_NOT_FOUND = :list_not_found
            MISSING_URL = :missing_url
            NEWS_NOT_FOUND = :news_not_found
            PAGINATION_STALLED = :pagination_stalled
            REPLAY_UNAVAILABLE = :replay_unavailable
            RETWEETERS_INCOMPLETE = :retweeters_incomplete
            SEARCH_UNAVAILABLE = :search_unavailable
            SPACE_CANCELED = :space_canceled
            SPACE_NOT_ENDED = :space_not_ended
            TELEGRAM_UNAVAILABLE = :telegram_unavailable
            TOO_MANY_STREAMS = :too_many_streams
            TOPUP_IN_PROGRESS = :topup_in_progress
            UNSUPPORTED_CURSOR_PARAMETER = :unsupported_cursor_parameter
            UNSUPPORTED_MEDIA_COMBINATION = :unsupported_media_combination
            X_AUTOMATION_REFUSED = :x_automation_refused
            X_COMMUNITY_CREATION_CLOSED = :x_community_creation_closed
            X_COMMUNITY_NOT_JOINED = :x_community_not_joined
            X_COMMUNITY_NOT_SELECTABLE = :x_community_not_selectable
            X_COMMUNITY_POST_PUBLIC = :x_community_post_public
            X_COMMUNITY_POST_REMOVED = :x_community_post_removed
            X_DM_NOT_DELETED = :x_dm_not_deleted
            X_DM_NOT_SENT = :x_dm_not_sent
            X_IMAGE_INVALID = :x_image_invalid
            X_MEDIA_REJECTED = :x_media_rejected
            X_POST_NOT_SENT = :x_post_not_sent
            X_REPLY_NOT_ALLOWED = :x_reply_not_allowed
            X_REPLY_TARGET_UNAVAILABLE = :x_reply_target_unavailable
            X_VIDEO_TOO_LARGE = :x_video_too_large
            X_VIDEO_TOO_LONG = :x_video_too_long

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see XTwitterScraper::Models::Error::Error::StructuredError#type
          module Type
            extend XTwitterScraper::Internal::Type::Enum

            API_ERROR = :api_error
            AUTHENTICATION_ERROR = :authentication_error
            BILLING_ERROR = :billing_error
            DEPENDENCY_ERROR = :dependency_error
            INVALID_REQUEST_ERROR = :invalid_request_error
            PERMISSION_ERROR = :permission_error
            RATE_LIMIT_ERROR = :rate_limit_error

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(Symbol, XTwitterScraper::Models::Error::Error::LegacyErrorCode, XTwitterScraper::Models::Error::Error::StructuredError)]
      end
    end
  end
end
