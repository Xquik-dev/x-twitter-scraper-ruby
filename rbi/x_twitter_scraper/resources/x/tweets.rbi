# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Resources
    class X
      class Tweets
        # X write actions (tweets, likes, follows, DMs)
        sig { returns(XTwitterScraper::Resources::X::Tweets::Like) }
        attr_reader :like

        # X write actions (tweets, likes, follows, DMs)
        sig { returns(XTwitterScraper::Resources::X::Tweets::Retweet) }
        attr_reader :retweet

        sig { returns(XTwitterScraper::Resources::X::Tweets::Bookmark) }
        attr_reader :bookmark

        # Create tweet
        sig do
          params(
            account: String,
            idempotency_key: String,
            community_id: String,
            is_note_tweet: T::Boolean,
            media: T::Array[String],
            media_ids: T::Array[String],
            reply_to_tweet_id: String,
            text: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetCreateResponse)
        end
        def create(
          # Body param: X account (@username or account ID)
          account:,
          # Header param: Generate one unique value for each intended write. Reuse it only
          # when retrying the exact same account, action, target, and payload. A reused key
          # returns the original action. Reusing it with different input returns 409. Replay
          # protection remains active for at least 90 days.
          idempotency_key:,
          # Body param
          community_id: nil,
          # Body param
          is_note_tweet: nil,
          # Body param: Array of public media URLs to attach. Supports up to 4 images or
          # exactly 1 MP4 video up to 100 MB. Each URL must be publicly reachable. Attached
          # media adds 2 credits per started MB across all files.
          media: nil,
          # Body param: Media IDs from `POST /x/media`, uploaded with this account. IDs
          # last 24 hours. Send up to 4 image IDs or exactly 1 video ID. Send `media` or
          # `media_ids`, not both. Media adds 2 credits per started MB across all files.
          media_ids: nil,
          # Body param
          reply_to_tweet_id: nil,
          # Body param: Tweet text (optional when media is provided)
          text: nil,
          request_options: {}
        )
        end

        # Get tweet with full text, author, metrics & media
        sig do
          params(
            id: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetRetrieveResponse)
        end
        def retrieve(
          # Numeric tweet ID, 15-20 digits
          id,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Get multiple tweets by IDs
        sig do
          params(
            ids: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetListResponse)
        end
        def list(
          # Comma-separated tweet IDs (max 100)
          ids:,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Delete tweet
        sig do
          params(
            id: String,
            account: String,
            idempotency_key: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetDeleteResponse)
        end
        def delete(
          # Path param: Tweet ID to delete
          id,
          # Body param: X account identifier (@username or account ID)
          account:,
          # Header param: Generate one unique value for each intended write. Reuse it only
          # when retrying the exact same account, action, target, and payload. A reused key
          # returns the original action. Reusing it with different input returns 409. Replay
          # protection remains active for at least 90 days.
          idempotency_key:,
          request_options: {}
        )
        end

        # Returns liker profiles that X makes visible for the post. X can withhold liker
        # identities even when the post reports likes. In that case this endpoint returns
        # 424 `favoriters_unavailable` instead of a misleading empty success.
        sig do
          params(
            id: String,
            bio_contains: String,
            blue_verified_only: T::Boolean,
            business_email_only: T::Boolean,
            cursor: String,
            email_domains: String,
            fields: String,
            has_email: T::Boolean,
            has_location: T::Boolean,
            has_website: T::Boolean,
            location_contains: String,
            max_followers: Integer,
            max_following: Integer,
            max_statuses: Integer,
            min_account_age_days: Integer,
            min_followers: Integer,
            min_following: Integer,
            min_statuses: Integer,
            omit: String,
            page_size: Integer,
            username_contains: String,
            verified_only: T::Boolean,
            verified_type: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::PaginatedUsers)
        end
        def get_favoriters(
          # Tweet ID to get favoriters
          id,
          # Match any comma-separated or line-separated bio term, ignoring case.
          bio_contains: nil,
          # Only return profiles X marks as blue verified. X marks many business &
          # government accounts blue too. Use verifiedType for 1 badge type.
          blue_verified_only: nil,
          # Only return profiles that publish an email outside free webmail, such as Gmail.
          business_email_only: nil,
          # Pagination cursor for favoriters
          cursor: nil,
          # Only return profiles with an email at one of these domains. Separate domains
          # with commas. Subdomains match.
          email_domains: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Only return profiles that publish an email.
          has_email: nil,
          # Only return profiles with a location.
          has_location: nil,
          # Only return profiles with a website.
          has_website: nil,
          # Match a location substring, ignoring case.
          location_contains: nil,
          # Maximum follower count. Missing counts pass this maximum.
          max_followers: nil,
          # Maximum following count.
          max_following: nil,
          # Maximum post count. maxPosts is also accepted.
          max_statuses: nil,
          # Minimum account age in whole days.
          min_account_age_days: nil,
          # Minimum follower count. Filtering happens before billing.
          min_followers: nil,
          # Minimum following count.
          min_following: nil,
          # Minimum post count. minPosts is also accepted.
          min_statuses: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          # Maximum user profiles requested from this page (20-200, default 200). Source,
          # filters, or credits can return fewer profiles. Keep requesting next_cursor while
          # has_next_page is true. Deprecated aliases remain accepted.
          page_size: nil,
          # Match a username substring, ignoring case.
          username_contains: nil,
          # Only return verified profiles.
          verified_only: nil,
          # Match the verification type exactly, ignoring case.
          verified_type: nil,
          request_options: {}
        )
        end

        # List quote tweets of a tweet
        sig do
          params(
            id: String,
            advanced_query: String,
            any_words: String,
            blue_verified_only: T::Boolean,
            bounding_box: String,
            card_name: String,
            cashtags: String,
            conversation_id: String,
            cursor: String,
            exact_phrase: String,
            exclude_source: String,
            exclude_words: String,
            fields: String,
            from_user: String,
            geocode: String,
            hashtags: String,
            include_replies: T::Boolean,
            in_reply_to_tweet_id: String,
            keywords: String,
            language: String,
            list_id: String,
            max_faves: Integer,
            max_id: String,
            max_quotes: Integer,
            max_replies: Integer,
            max_retweets: Integer,
            media_type:
              XTwitterScraper::X::TweetGetQuotesParams::MediaType::OrSymbol,
            mentioning: String,
            min_bookmarks: Integer,
            min_faves: Integer,
            min_likes: Integer,
            min_quotes: Integer,
            min_replies: Integer,
            min_retweets: Integer,
            min_views: Integer,
            mode: XTwitterScraper::X::TweetGetQuotesParams::Mode::OrSymbol,
            native_retweets: T::Boolean,
            near: String,
            news: T::Boolean,
            omit: String,
            page_size: Integer,
            place: String,
            place_country: String,
            point_radius: String,
            query_type:
              XTwitterScraper::X::TweetGetQuotesParams::QueryType::OrSymbol,
            quotes: XTwitterScraper::X::TweetGetQuotesParams::Quotes::OrSymbol,
            quotes_of_tweet_id: String,
            replies:
              XTwitterScraper::X::TweetGetQuotesParams::Replies::OrSymbol,
            retweets:
              XTwitterScraper::X::TweetGetQuotesParams::Retweets::OrSymbol,
            retweets_of_tweet_id: String,
            safe: T::Boolean,
            since_date: Date,
            since_id: String,
            since_time: String,
            source: String,
            to_user: String,
            until_date: Date,
            until_time: String,
            url: String,
            verified_only: T::Boolean,
            within: String,
            within_time: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::PaginatedTweets)
        end
        def get_quotes(
          # Numeric tweet ID to get quotes, 15-20 digits
          id,
          # Raw advanced search query appended as-is.
          advanced_query: nil,
          # Words or quoted phrases where any one can match. Separate with spaces, commas,
          # or lines.
          any_words: nil,
          # Only return tweets from Blue-verified authors.
          blue_verified_only: nil,
          # Geo bounding box, such as -74.1 40.6 -73.9 40.8.
          bounding_box: nil,
          # Match the Tweet card name.
          card_name: nil,
          # Cashtags separated by spaces, commas, or lines.
          cashtags: nil,
          # Conversation ID filter.
          conversation_id: nil,
          # Pagination cursor for quote tweets
          cursor: nil,
          # Exact phrase to match.
          exact_phrase: nil,
          # Exclude a source application.
          exclude_source: nil,
          # Words or quoted phrases to exclude. Separate with spaces, commas, or lines.
          exclude_words: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Filter by author username.
          from_user: nil,
          # Match latitude, longitude, and radius.
          geocode: nil,
          # Hashtags separated by spaces, commas, or lines.
          hashtags: nil,
          # Include reply quotes (default false)
          include_replies: nil,
          # Only replies to this tweet ID.
          in_reply_to_tweet_id: nil,
          # Words the Tweets must match, in X search syntax.
          keywords: nil,
          # Language code filter, e.g. en or tr.
          language: nil,
          # Search within a list ID.
          list_id: nil,
          # Maximum likes threshold. maxLikes is also accepted.
          max_faves: nil,
          # Return Tweets older than this Tweet ID.
          max_id: nil,
          # Maximum quotes threshold.
          max_quotes: nil,
          # Maximum replies threshold.
          max_replies: nil,
          # Maximum retweets threshold.
          max_retweets: nil,
          # Filter by media type.
          media_type: nil,
          # Filter tweets mentioning a username.
          mentioning: nil,
          # Minimum bookmark count threshold.
          min_bookmarks: nil,
          # Deprecated alias of min_likes, sent as minLikes.
          min_faves: nil,
          # Minimum likes. Its aliases are minFaves, min_likes & min_faves.
          min_likes: nil,
          # Minimum quote count threshold.
          min_quotes: nil,
          # Minimum replies threshold.
          min_replies: nil,
          # Minimum retweets threshold.
          min_retweets: nil,
          # Minimum view count threshold.
          min_views: nil,
          # Optional legacy pagination override. Filters such as keywords don't apply with
          # it.
          mode: nil,
          # Only return native reposts.
          native_retweets: nil,
          # Match a place name.
          near: nil,
          # Only return news results.
          news: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          # Maximum page items (1-100, default 20). Source, filters, or credits can reduce
          # results. Continue while has_next_page is true. Deprecated limit and count
          # aliases remain accepted.
          page_size: nil,
          # Search within a place ID.
          place: nil,
          # Search within a country code.
          place_country: nil,
          # Geo point radius, such as -73.99 40.73 25mi.
          point_radius: nil,
          # Latest for newest first, or Top for the quotes X ranks highest. A later Latest
          # page can hold a newer quote. Top is X's ranking, not a count order, & a later
          # page can hold a quote X ranks higher. Any case works. Alias sort, which also
          # takes Recency & Relevance. Send the same value with each cursor. Standard pages
          # list Latest.
          query_type: nil,
          # Quote mode.
          quotes: nil,
          # Only quotes of this tweet ID.
          quotes_of_tweet_id: nil,
          # Reply mode.
          replies: nil,
          # Retweet mode.
          retweets: nil,
          # Only retweets of this tweet ID.
          retweets_of_tweet_id: nil,
          # Enable the safe-search filter.
          safe: nil,
          # Start date in YYYY-MM-DD format.
          since_date: nil,
          # Return Tweets newer than this Tweet ID.
          since_id: nil,
          # Unix timestamp - return quotes posted after this time
          since_time: nil,
          # Match the source application.
          source: nil,
          # Filter replies sent to a username.
          to_user: nil,
          # End date in YYYY-MM-DD format.
          until_date: nil,
          # Unix timestamp - return quotes posted before this time
          until_time: nil,
          # URL substring or domain filter.
          url: nil,
          # Only return tweets from verified authors.
          verified_only: nil,
          # Set the radius for the near filter.
          within: nil,
          # Match Tweets inside a recent time window.
          within_time: nil,
          request_options: {}
        )
        end

        # Returns direct replies. Omit mode for automatic maximum coverage with resumable
        # pagination. Complete mode returns nested replies, diagnostics, and 424 when
        # direct coverage stays below 80%.
        sig do
          params(
            id: String,
            after: String,
            any_words: String,
            blue_verified_only: T::Boolean,
            cashtags: String,
            conversation_id: String,
            cursor: String,
            exact_phrase: String,
            exclude_original_author: T::Boolean,
            exclude_words: String,
            fields: String,
            from_user: String,
            hashtags: String,
            has_media_only: T::Boolean,
            include_hidden: T::Boolean,
            include_original_post: T::Boolean,
            in_reply_to_tweet_id: String,
            language: String,
            limit: Integer,
            max_depth: Integer,
            max_faves: Integer,
            max_id: String,
            max_quotes: Integer,
            max_replies: Integer,
            max_retweets: Integer,
            media_type:
              XTwitterScraper::X::TweetGetRepliesParams::MediaType::OrSymbol,
            mentioning: String,
            min_bookmarks: Integer,
            min_faves: Integer,
            min_likes: Integer,
            min_quotes: Integer,
            min_replies: Integer,
            min_retweets: Integer,
            min_views: Integer,
            mode: XTwitterScraper::X::TweetGetRepliesParams::Mode::OrSymbol,
            native_retweets: T::Boolean,
            omit: String,
            page_size: Integer,
            quotes: XTwitterScraper::X::TweetGetRepliesParams::Quotes::OrSymbol,
            quotes_of_tweet_id: String,
            replies:
              XTwitterScraper::X::TweetGetRepliesParams::Replies::OrSymbol,
            retweets:
              XTwitterScraper::X::TweetGetRepliesParams::Retweets::OrSymbol,
            retweets_of_tweet_id: String,
            scope: XTwitterScraper::X::TweetGetRepliesParams::Scope::OrSymbol,
            since_date: Date,
            since_id: String,
            since_time: String,
            sort: XTwitterScraper::X::TweetGetRepliesParams::Sort::OrSymbol,
            to_user: String,
            until_date: Date,
            until_time: String,
            url: String,
            verified_only: T::Boolean,
            within_time: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetGetRepliesResponse)
        end
        def get_replies(
          # Tweet ID to get replies
          id,
          # Legacy cursor alias. Prefer cursor.
          after: nil,
          # Words or quoted phrases where any one can match. Separate with spaces, commas,
          # or lines.
          any_words: nil,
          # Only return tweets from Blue-verified authors.
          blue_verified_only: nil,
          # Cashtags separated by spaces, commas, or lines.
          cashtags: nil,
          # Conversation ID filter.
          conversation_id: nil,
          # Cursor from the previous response. Xquik cursors resume automatic coverage.
          # Existing unprefixed cursors keep legacy standard behavior.
          cursor: nil,
          # Exact phrase to match.
          exact_phrase: nil,
          # Exclude replies written by the source-post author.
          exclude_original_author: nil,
          # Words or quoted phrases to exclude. Separate with spaces, commas, or lines.
          exclude_words: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Filter by author username.
          from_user: nil,
          # Hashtags separated by spaces, commas, or lines.
          hashtags: nil,
          # Only return replies containing media.
          has_media_only: nil,
          # Complete mode only. Adds the replies the post's author hid, each with
          # hiddenByAuthor true. They count toward limit like any reply. A paged read
          # answers 400. Get its hidden replies from GET /x/tweets/{id}/hidden-replies.
          include_hidden: nil,
          # Include the source post and count it toward limit.
          include_original_post: nil,
          # Only replies to this tweet ID.
          in_reply_to_tweet_id: nil,
          # Language code filter, e.g. en or tr.
          language: nil,
          # With mode=complete, maximum combined direct and nested reply rows (1-25000,
          # default 25000). Automatic pages accept 1-300. Standard pages accept 1-100.
          # Prefer pageSize outside complete mode.
          limit: nil,
          # Maximum reply depth from the source post.
          max_depth: nil,
          # Maximum likes threshold. maxLikes is also accepted.
          max_faves: nil,
          # Return Tweets older than this Tweet ID.
          max_id: nil,
          # Maximum quotes threshold.
          max_quotes: nil,
          # Maximum replies threshold.
          max_replies: nil,
          # Maximum retweets threshold.
          max_retweets: nil,
          # Filter by media type.
          media_type: nil,
          # Filter tweets mentioning a username.
          mentioning: nil,
          # Minimum bookmark count threshold.
          min_bookmarks: nil,
          # Deprecated alias of min_likes, sent as minLikes.
          min_faves: nil,
          # Minimum likes. Its aliases are minFaves, min_likes & min_faves.
          min_likes: nil,
          # Minimum quote count threshold.
          min_quotes: nil,
          # Minimum replies threshold.
          min_replies: nil,
          # Minimum retweets threshold.
          min_retweets: nil,
          # Minimum view count threshold.
          min_views: nil,
          # Optional advanced override. Omit mode for automatic maximum direct reply
          # coverage with pagination. Standard keeps legacy pagination. Complete returns
          # direct and nested replies with diagnostics, scope, depth, sorting, and
          # original-post controls.
          mode: nil,
          # Only return native reposts.
          native_retweets: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          # Automatic pages accept 1-300 Tweets. Standard pages keep 1-100. Default 20.
          # Continue while has_next_page is true. Deprecated aliases remain accepted.
          page_size: nil,
          # Quote mode.
          quotes: nil,
          # Only quotes of this tweet ID.
          quotes_of_tweet_id: nil,
          # Reply mode.
          replies: nil,
          # Retweet mode.
          retweets: nil,
          # Only retweets of this tweet ID.
          retweets_of_tweet_id: nil,
          # Select all replies, direct replies, or nested replies.
          scope: nil,
          # Start date in YYYY-MM-DD format.
          since_date: nil,
          # Return Tweets newer than this Tweet ID.
          since_id: nil,
          # Unix timestamp - return replies posted after this time
          since_time: nil,
          # Sort the selected replies before applying limit.
          sort: nil,
          # Filter replies sent to a username.
          to_user: nil,
          # End date in YYYY-MM-DD format.
          until_date: nil,
          # Unix timestamp - return replies posted before this time
          until_time: nil,
          # URL substring or domain filter.
          url: nil,
          # Only return tweets from verified authors.
          verified_only: nil,
          # Match Tweets inside a recent time window.
          within_time: nil,
          request_options: {}
        )
        end

        # List users who retweeted a tweet
        sig do
          params(
            id: String,
            bio_contains: String,
            blue_verified_only: T::Boolean,
            business_email_only: T::Boolean,
            cursor: String,
            email_domains: String,
            enrich_profiles: T::Boolean,
            fields: String,
            has_email: T::Boolean,
            has_location: T::Boolean,
            has_website: T::Boolean,
            include_retweet_timestamp: T::Boolean,
            location_contains: String,
            max_followers: Integer,
            max_following: Integer,
            max_statuses: Integer,
            min_account_age_days: Integer,
            min_followers: Integer,
            min_following: Integer,
            min_statuses: Integer,
            omit: String,
            page_size: Integer,
            username_contains: String,
            verified_only: T::Boolean,
            verified_type: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::PaginatedUsers)
        end
        def get_retweeters(
          # Tweet ID to get retweeters
          id,
          # Match any comma-separated or line-separated bio term, ignoring case.
          bio_contains: nil,
          # Only return profiles X marks as blue verified. X marks many business &
          # government accounts blue too. Use verifiedType for 1 badge type.
          blue_verified_only: nil,
          # Only return profiles that publish an email outside free webmail, such as Gmail.
          business_email_only: nil,
          # Pagination cursor for retweeters
          cursor: nil,
          # Only return profiles with an email at one of these domains. Separate domains
          # with commas. Subdomains match.
          email_domains: nil,
          # Add each row's full profile, as GET /x/users/{id} returns it. Pages take several
          # seconds longer.
          enrich_profiles: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Only return profiles that publish an email.
          has_email: nil,
          # Only return profiles with a location.
          has_location: nil,
          # Only return profiles with a website.
          has_website: nil,
          # Look up repost event times.
          include_retweet_timestamp: nil,
          # Match a location substring, ignoring case.
          location_contains: nil,
          # Maximum follower count. Missing counts pass this maximum.
          max_followers: nil,
          # Maximum following count.
          max_following: nil,
          # Maximum post count. maxPosts is also accepted.
          max_statuses: nil,
          # Minimum account age in whole days.
          min_account_age_days: nil,
          # Minimum follower count. Filtering happens before billing.
          min_followers: nil,
          # Minimum following count.
          min_following: nil,
          # Minimum post count. minPosts is also accepted.
          min_statuses: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          # Maximum user profiles requested from this page (20-200, default 200). Source,
          # filters, or credits can return fewer profiles. Keep requesting next_cursor while
          # has_next_page is true. Deprecated aliases remain accepted.
          page_size: nil,
          # Match a username substring, ignoring case.
          username_contains: nil,
          # Only return verified profiles.
          verified_only: nil,
          # Match the verification type exactly, ignoring case.
          verified_type: nil,
          request_options: {}
        )
        end

        # Get full conversation thread for a tweet
        sig do
          params(
            id: String,
            any_words: String,
            blue_verified_only: T::Boolean,
            cashtags: String,
            conversation_id: String,
            cursor: String,
            exact_phrase: String,
            exclude_words: String,
            fields: String,
            from_user: String,
            hashtags: String,
            in_reply_to_tweet_id: String,
            language: String,
            max_faves: Integer,
            max_id: String,
            max_quotes: Integer,
            max_replies: Integer,
            max_retweets: Integer,
            media_type:
              XTwitterScraper::X::TweetGetThreadParams::MediaType::OrSymbol,
            mentioning: String,
            min_bookmarks: Integer,
            min_faves: Integer,
            min_likes: Integer,
            min_quotes: Integer,
            min_replies: Integer,
            min_retweets: Integer,
            min_views: Integer,
            native_retweets: T::Boolean,
            omit: String,
            page_size: Integer,
            quotes: XTwitterScraper::X::TweetGetThreadParams::Quotes::OrSymbol,
            quotes_of_tweet_id: String,
            replies:
              XTwitterScraper::X::TweetGetThreadParams::Replies::OrSymbol,
            retweets:
              XTwitterScraper::X::TweetGetThreadParams::Retweets::OrSymbol,
            retweets_of_tweet_id: String,
            since_date: Date,
            since_id: String,
            to_user: String,
            until_date: Date,
            url: String,
            verified_only: T::Boolean,
            within_time: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::PaginatedTweets)
        end
        def get_thread(
          # Tweet ID to get thread context
          id,
          # Words or quoted phrases where any one can match. Separate with spaces, commas,
          # or lines.
          any_words: nil,
          # Only return tweets from Blue-verified authors.
          blue_verified_only: nil,
          # Cashtags separated by spaces, commas, or lines.
          cashtags: nil,
          # Conversation ID filter.
          conversation_id: nil,
          # Pagination cursor for thread tweets
          cursor: nil,
          # Exact phrase to match.
          exact_phrase: nil,
          # Words or quoted phrases to exclude. Separate with spaces, commas, or lines.
          exclude_words: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Filter by author username.
          from_user: nil,
          # Hashtags separated by spaces, commas, or lines.
          hashtags: nil,
          # Only replies to this tweet ID.
          in_reply_to_tweet_id: nil,
          # Language code filter, e.g. en or tr.
          language: nil,
          # Maximum likes threshold. maxLikes is also accepted.
          max_faves: nil,
          # Return Tweets at or below this ID.
          max_id: nil,
          # Maximum quotes threshold.
          max_quotes: nil,
          # Maximum replies threshold.
          max_replies: nil,
          # Maximum retweets threshold.
          max_retweets: nil,
          # Filter by media type.
          media_type: nil,
          # Filter tweets mentioning a username.
          mentioning: nil,
          # Minimum bookmark count threshold.
          min_bookmarks: nil,
          # Deprecated alias of min_likes, sent as minLikes.
          min_faves: nil,
          # Minimum likes. Its aliases are minFaves, min_likes & min_faves.
          min_likes: nil,
          # Minimum quote count threshold.
          min_quotes: nil,
          # Minimum replies threshold.
          min_replies: nil,
          # Minimum retweets threshold.
          min_retweets: nil,
          # Minimum view count threshold.
          min_views: nil,
          # Only return native reposts.
          native_retweets: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          # Maximum page items (1-100, default 20). Source, filters, or credits can reduce
          # results. Continue while has_next_page is true. Deprecated limit and count
          # aliases remain accepted.
          page_size: nil,
          # Quote mode.
          quotes: nil,
          # Only quotes of this tweet ID.
          quotes_of_tweet_id: nil,
          # Reply mode.
          replies: nil,
          # Retweet mode.
          retweets: nil,
          # Only retweets of this tweet ID.
          retweets_of_tweet_id: nil,
          # Start date in YYYY-MM-DD format.
          since_date: nil,
          # Return Tweets whose IDs exceed this ID. Searches accept `since_id` & `max_id`
          # bounds.
          since_id: nil,
          # Filter replies sent to a username.
          to_user: nil,
          # End date in YYYY-MM-DD format.
          until_date: nil,
          # URL substring or domain filter.
          url: nil,
          # Only return tweets from verified authors.
          verified_only: nil,
          # Keeps Tweets from a recent window, such as 90m or 7d. Use a whole number & s, m,
          # h or d.
          within_time: nil,
          request_options: {}
        )
        end

        # No-mode search maximizes coverage. New cursorless `Latest` sessions return rows
        # newest-first across cursor pages. Existing cursors preserve their established
        # ordering.
        sig do
          params(
            q: String,
            advanced_query: String,
            any_words: String,
            blue_verified_only: T::Boolean,
            bounding_box: String,
            card_name: String,
            cashtags: String,
            conversation_id: String,
            cursor: String,
            exact_phrase: String,
            exclude_source: String,
            exclude_words: String,
            fields: String,
            from_user: String,
            geocode: String,
            hashtags: String,
            image_shows: String,
            in_reply_to_tweet_id: String,
            keywords: String,
            language: String,
            limit: Integer,
            list_id: String,
            max_faves: Integer,
            max_id: String,
            max_quotes: Integer,
            max_replies: Integer,
            max_retweets: Integer,
            media_type:
              XTwitterScraper::X::TweetSearchParams::MediaType::OrSymbol,
            mentioning: String,
            min_bookmarks: Integer,
            min_faves: Integer,
            min_likes: Integer,
            min_quotes: Integer,
            min_replies: Integer,
            min_retweets: Integer,
            min_views: Integer,
            mode: XTwitterScraper::X::TweetSearchParams::Mode::OrSymbol,
            native_retweets: T::Boolean,
            near: String,
            news: T::Boolean,
            omit: String,
            place: String,
            place_country: String,
            point_radius: String,
            query_type:
              XTwitterScraper::X::TweetSearchParams::QueryType::OrSymbol,
            quotes: XTwitterScraper::X::TweetSearchParams::Quotes::OrSymbol,
            quotes_of_tweet_id: String,
            replies: XTwitterScraper::X::TweetSearchParams::Replies::OrSymbol,
            retweets: XTwitterScraper::X::TweetSearchParams::Retweets::OrSymbol,
            retweets_of_tweet_id: String,
            safe: T::Boolean,
            since_date: Date,
            since_id: String,
            since_time: String,
            source: String,
            text_only_terms: String,
            to_user: String,
            topic: String,
            until_date: Date,
            until_time: String,
            url: String,
            verified_only: T::Boolean,
            within: String,
            within_time: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetSearchResponse::Variants)
        end
        def search(
          # Query, Tweet ID, or status URL. Valid inline bounds apply per page.
          q: nil,
          # Raw advanced search query appended as-is.
          advanced_query: nil,
          # Words or quoted phrases where any one can match. Separate with spaces, commas,
          # or lines.
          any_words: nil,
          # Only return tweets from Blue-verified authors.
          blue_verified_only: nil,
          # Geo bounding box, e.g. -74.1 40.6 -73.9 40.8.
          bounding_box: nil,
          # Match the Tweet card name.
          card_name: nil,
          # Cashtags separated by spaces, commas, or lines.
          cashtags: nil,
          # Conversation ID filter.
          conversation_id: nil,
          # Cursor from the previous response. Xquik cursors resume automatic coverage.
          # Existing unprefixed cursors keep legacy standard behavior.
          cursor: nil,
          # Exact phrase to match.
          exact_phrase: nil,
          # Exclude a source application.
          exclude_source: nil,
          # Words or quoted phrases to exclude. Separate with spaces, commas, or lines.
          exclude_words: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Filter by author username.
          from_user: nil,
          # Match latitude, longitude, and radius.
          geocode: nil,
          # Hashtags separated by spaces, commas, or lines.
          hashtags: nil,
          # Keep only posts whose photos show this. Send charts, screenshots,
          # product_photos, memes or people, or describe it in words, such as a rocket.
          # AI-powered analysis checks posts with photos X doesn't mark sensitive & keeps
          # scores of 0.5 or more. Other posts stay out at no charge. Each kept post costs 2
          # credits, the AI analysis price, instead of the read price, & a post the filter
          # drops costs nothing. imageFilter states the cutoff & counts.
          image_shows: nil,
          # Only replies to this tweet ID.
          in_reply_to_tweet_id: nil,
          # Words the Tweets must match, in X search syntax.
          keywords: nil,
          # Language code filter, e.g. en or tr.
          language: nil,
          # Result upper bound. Omit it for the existing 20-row page size. Explicit coverage
          # defaults to 2000 and allows 10000. For paid requests, remaining credits can
          # reduce results. Zero affordable results returns 402.
          limit: nil,
          # Search within a list ID.
          list_id: nil,
          # Maximum likes threshold. maxLikes is also accepted.
          max_faves: nil,
          # Return Tweets older than this Tweet ID.
          max_id: nil,
          # Maximum quotes threshold.
          max_quotes: nil,
          # Maximum replies threshold.
          max_replies: nil,
          # Maximum retweets threshold.
          max_retweets: nil,
          # Filter by media type.
          media_type: nil,
          # Filter tweets mentioning a username.
          mentioning: nil,
          # Minimum bookmark count threshold.
          min_bookmarks: nil,
          # Deprecated alias of min_likes, sent as minLikes.
          min_faves: nil,
          # Minimum likes. Its aliases are minFaves, min_likes & min_faves.
          min_likes: nil,
          # Minimum quote count threshold.
          min_quotes: nil,
          # Minimum replies threshold.
          min_replies: nil,
          # Minimum retweets threshold.
          min_retweets: nil,
          # Minimum view count threshold.
          min_views: nil,
          # Omit mode for resumable maximum coverage. Standard keeps legacy pagination.
          # Coverage returns diagnostics once and rejects cursors.
          mode: nil,
          # Only return native reposts.
          native_retweets: nil,
          # Match a place name.
          near: nil,
          # Only return news results.
          news: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          # Search within a place ID.
          place: nil,
          # Search within a country code.
          place_country: nil,
          # Geo point radius, e.g. -73.99 40.73 25mi.
          point_radius: nil,
          # Sort order - Latest (chronological) or Top (engagement-ranked)
          query_type: nil,
          # Quote mode.
          quotes: nil,
          # Only quotes of this tweet ID.
          quotes_of_tweet_id: nil,
          # Reply mode.
          replies: nil,
          # Retweet mode.
          retweets: nil,
          # Only retweets of this tweet ID.
          retweets_of_tweet_id: nil,
          # Enable the safe-search filter.
          safe: nil,
          # Start date in YYYY-MM-DD format.
          since_date: nil,
          # Return Tweets newer than this Tweet ID.
          since_id: nil,
          # Inclusive ISO bound.
          since_time: nil,
          # Match the source application.
          source: nil,
          # Keeps a post only when at least 1 of these words or quoted phrases appears
          # outside the author's name and username, such as in its text, a link, its card or
          # a quoted post.
          text_only_terms: nil,
          # Filter replies sent to a username.
          to_user: nil,
          # Keep only posts about this topic. AI-powered analysis asks "Is this post about
          # <topic>?" of each post & keeps scores of 0.5 or more. It reads post text & safe
          # photos. Each kept post costs 2 credits, the AI analysis price, instead of the
          # read price, & a post the filter drops costs nothing. limit counts checked posts,
          # & only kept posts come back. topicFilter states the cutoff & counts.
          topic: nil,
          # End date in YYYY-MM-DD format.
          until_date: nil,
          # Exclusive ISO bound.
          until_time: nil,
          # URL substring or domain filter.
          url: nil,
          # Only return tweets from verified authors.
          verified_only: nil,
          # Set the radius for the near filter.
          within: nil,
          # Match Tweets inside a recent time window.
          within_time: nil,
          request_options: {}
        )
        end

        # Returns where each t.co link leads, as X's own redirect says. Xquik reads the
        # redirect and never visits the target site. A link t.co does not have comes back
        # without `resolvedUrl` and costs nothing. A link X does not answer for in time
        # comes back in `unprocessedUrls`, free. Each resolved link costs 1 credit.
        sig do
          params(
            urls: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetResolveLinksResponse)
        end
        def resolve_links(
          # Links of the form `https://t.co/Xe1nm2pkSX`, separated by commas, as many as the
          # URL holds. Any other link is refused. A link sent twice counts once. A longer
          # URL fails at the edge before Xquik reads it.
          urls:,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Returns the tweets X ranks highest by 1 metric over the last day, week or month.
        # Covers all of X unless you pick a country or a language. Pages hold up to 20
        # tweets, and the list ends at 100. Each tweet costs 1 credit. Top tweet lists
        # come back reliably.
        sig do
          params(
            metric:
              XTwitterScraper::Models::X::TweetListTopParams::Metric::OrSymbol,
            window:
              XTwitterScraper::Models::X::TweetListTopParams::Window::OrSymbol,
            country: String,
            language: String,
            cursor: String,
            page_budget_ms: Integer,
            page_size: Integer,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::PaginatedTweets)
        end
        def list_top(
          # What to rank tweets by. Defaults to likes. Singular names work too, such as
          # like.
          metric: nil,
          # How far back to look. Defaults to day. Also takes 24h, 7d, 30d, daily, weekly
          # and monthly.
          window: nil,
          # Only tweets from 1 country, as a 2- or 3-letter ISO 3166 code, such as US or
          # USA. Send country or language, not both.
          country: nil,
          # Only tweets in 1 language, as a 2-letter code, such as en. Send country or
          # language, not both.
          language: nil,
          # Pagination cursor for collection results. Also read as next_cursor, next_token,
          # pagination_token or continuation_token.
          cursor: nil,
          page_budget_ms: nil,
          # Items per page (1-100, default 20). Source, filters or credits can return fewer.
          # Follow next_cursor for more pages. Its aliases are limit, count, max_results,
          # maxItems, max_items & per_page.
          page_size: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Returns the HTML that X gives websites to embed 1 public tweet, with the tweet's
        # link and author.
        sig do
          params(
            id: String,
            theme:
              XTwitterScraper::Models::X::TweetEmbedParams::Theme::OrSymbol,
            hide_media: T::Boolean,
            hide_thread: T::Boolean,
            omit_script: T::Boolean,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetEmbedResponse)
        end
        def embed(
          # Tweet ID or URL-encoded tweet URL, such as x.com/nasa/status/20. Takes x.com &
          # twitter.com links with or without https://, www., mobile., a query or a
          # fragment, & /i/status or /i/web/status links. Anything else gets 400
          # `invalid_tweet_id`.
          id,
          # Color theme of the embed. X uses light when left out.
          theme: nil,
          # Set `true` to leave photos, videos, and link cards out.
          hide_media: nil,
          # Set `true` to leave the tweet this one replies to out.
          hide_thread: nil,
          # Set `true` to leave the widget script tag out, for pages that load it once
          # themselves.
          omit_script: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Returns the replies the post's author hid, oldest first, with the replies to
        # them. A post without hidden replies returns an empty list.
        sig do
          params(
            id: String,
            cursor: String,
            page_size: Integer,
            from_user: String,
            to_user: String,
            mentioning: String,
            language: String,
            since_date: Date,
            until_date: Date,
            media_type:
              XTwitterScraper::Models::X::TweetGetHiddenRepliesParams::MediaType::OrSymbol,
            min_likes: Integer,
            min_retweets: Integer,
            min_replies: Integer,
            min_quotes: Integer,
            min_views: Integer,
            min_bookmarks: Integer,
            max_faves: Integer,
            max_retweets: Integer,
            max_replies: Integer,
            max_quotes: Integer,
            blue_verified_only: T::Boolean,
            since_id: String,
            max_id: String,
            within_time: String,
            native_retweets: T::Boolean,
            verified_only: T::Boolean,
            replies:
              XTwitterScraper::Models::X::TweetGetHiddenRepliesParams::Replies::OrSymbol,
            retweets:
              XTwitterScraper::Models::X::TweetGetHiddenRepliesParams::Retweets::OrSymbol,
            quotes:
              XTwitterScraper::Models::X::TweetGetHiddenRepliesParams::Quotes::OrSymbol,
            exact_phrase: String,
            exclude_words: String,
            any_words: String,
            hashtags: String,
            cashtags: String,
            url: String,
            conversation_id: String,
            in_reply_to_tweet_id: String,
            quotes_of_tweet_id: String,
            retweets_of_tweet_id: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::PaginatedTweets)
        end
        def get_hidden_replies(
          id,
          # Pagination cursor for collection results. Also read as next_cursor, next_token,
          # pagination_token or continuation_token.
          cursor: nil,
          # Items per page. A page holds up to 10,000, so a larger pageSize gets the largest
          # page. Default 20. Source, filters or credits can return fewer. Follow
          # next_cursor for more pages. Its aliases are limit, count, max_results, maxItems,
          # max_items & per_page.
          page_size: nil,
          # Filter by author username. Account searches include all of the account's posts &
          # reposts.
          from_user: nil,
          # Filter replies sent to a username.
          to_user: nil,
          # Filter tweets mentioning a username.
          mentioning: nil,
          # Filter by language. Its alias is `lang`. Language filters work for every
          # language X tags.
          language: nil,
          # Start date in YYYY-MM-DD format, as a UTC day. A date means one thing in any
          # common form.
          since_date: nil,
          # End date in YYYY-MM-DD format, as a UTC day, inclusive, so its own posts count.
          until_date: nil,
          # Filter media. Its aliases are has_video & has_media.
          media_type: nil,
          # Minimum likes. Its aliases are minFaves, min_likes & min_faves.
          min_likes: nil,
          # Minimum retweets threshold.
          min_retweets: nil,
          # Minimum replies threshold.
          min_replies: nil,
          # Minimum quote count threshold.
          min_quotes: nil,
          # Minimum view count threshold.
          min_views: nil,
          # Minimum bookmark count threshold.
          min_bookmarks: nil,
          # Maximum likes threshold. maxLikes & max_likes also work.
          max_faves: nil,
          # Maximum retweets threshold.
          max_retweets: nil,
          # Maximum replies threshold.
          max_replies: nil,
          # Maximum quotes threshold.
          max_quotes: nil,
          # Only return tweets from Blue-verified authors.
          blue_verified_only: nil,
          # Return Tweets whose IDs exceed this ID. Searches accept `since_id` & `max_id`
          # bounds.
          since_id: nil,
          # Return Tweets at or below this ID.
          max_id: nil,
          # Keeps Tweets from a recent window, such as 90m or 7d. Use a whole number & s, m,
          # h or d.
          within_time: nil,
          # Only return native reposts.
          native_retweets: nil,
          # Only return tweets from verified authors.
          verified_only: nil,
          # Reply mode. Exclude keeps own-thread replies.
          replies: nil,
          # Only when the caller requests a repost mode.
          retweets: nil,
          # Only when the caller requests a quote mode.
          quotes: nil,
          # Match this exact phrase, word for word.
          exact_phrase: nil,
          # Words or quoted phrases to exclude. Separate with spaces, commas, or lines.
          exclude_words: nil,
          # Words or quoted phrases where any one can match. Separate with spaces, commas,
          # or lines.
          any_words: nil,
          # Hashtags separated by spaces, commas, or lines.
          hashtags: nil,
          # Cashtags separated by spaces, commas, or lines.
          cashtags: nil,
          # URL substring or domain filter.
          url: nil,
          # Conversation ID filter.
          conversation_id: nil,
          # Only replies to this tweet ID.
          in_reply_to_tweet_id: nil,
          # Only quotes of this tweet ID.
          quotes_of_tweet_id: nil,
          # Only retweets of this tweet ID.
          retweets_of_tweet_id: nil,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Returns engagement insights for 1 tweet. They are engagements per hour since it
        # went up, per view and per follower of its author, and how far it spread. Each
        # report costs 1 credit, whatever it reads.
        sig do
          params(
            id: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetGetInsightsResponse)
        end
        def get_insights(
          # Tweet ID or URL-encoded tweet URL, such as x.com/nasa/status/20. Takes x.com &
          # twitter.com links with or without https://, www., mobile., a query or a
          # fragment, & /i/status or /i/web/status links. Anything else gets 400
          # `invalid_tweet_id`.
          id,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Returns the user IDs of a post's reposters, in the order & pages of
        # /x/tweets/{id}/retweeters. Use it when you need IDs only. Each ID costs 1
        # credit. A post nobody reposted returns an empty list for free.
        sig do
          params(
            id: String,
            cursor: String,
            page_size: Integer,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::PaginatedUserIds)
        end
        def get_retweeter_ids(
          # Tweet ID or URL-encoded tweet URL, such as x.com/nasa/status/20. Takes x.com &
          # twitter.com links with or without https://, www., mobile., a query or a
          # fragment, & /i/status or /i/web/status links. Anything else gets 400
          # `invalid_tweet_id`.
          id,
          # Pagination cursor for collection results. Also read as next_cursor, next_token,
          # pagination_token or continuation_token.
          cursor: nil,
          # Profiles to request from this page. A page holds up to 10,000, so a larger
          # pageSize gets the largest page. Default 200. Source, filters or credits can
          # return fewer. Follow next_cursor for more pages. Its aliases are limit, count,
          # max_results, maxItems, max_items & per_page.
          page_size: nil,
          request_options: {}
        )
        end

        # Returns whether 1 account reposted the post. It finds recent reposts. An older
        # repost can return false, with complete false. Each check costs 1 credit.
        sig do
          params(
            id: String,
            user: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetCheckRepostResponse)
        end
        def check_repost(
          id,
          # User ID, username with or without @, or profile URL.
          user:,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Returns the caption tracks of 1 public tweet's videos. Each track has its
        # language, name, timed cues, and full text. A tweet without video, or a video
        # without captions, returns no track and costs nothing. Video subtitles come with
        # timed cues.
        sig do
          params(
            id: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetGetSubtitlesResponse)
        end
        def get_subtitles(
          # Tweet ID or URL-encoded tweet URL, such as x.com/nasa/status/20. Takes x.com &
          # twitter.com links with or without https://, www., mobile., a query or a
          # fragment, & /i/status or /i/web/status links. Anything else gets 400
          # `invalid_tweet_id`.
          id,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # Returns X's own translation of 1 public tweet into the language you pick, with
        # the links, mentions, and tags X places in the translated text. Posts & bios can
        # be translated into your language.
        sig do
          params(
            id: String,
            language: String,
            fields: String,
            omit: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(XTwitterScraper::Models::X::TweetTranslateResponse)
        end
        def translate(
          # Tweet ID or URL-encoded tweet URL, such as x.com/nasa/status/20. Takes x.com &
          # twitter.com links with or without https://, www., mobile., a query or a
          # fragment, & /i/status or /i/web/status links. Anything else gets 400
          # `invalid_tweet_id`.
          id,
          # Language code to translate into, such as `en`, `tr`, `pt-br`, or `zh-tw`. Upper
          # and lower case both work.
          language:,
          # Fields to keep in each row, comma-separated. Use dots for nested fields, such as
          # author.username. A list keeps the field in each item. Case & underscores do not
          # matter. A row that lacks a field leaves it out. Cursors, counts & diagnostics
          # always stay. An unknown name answers 400 unknown_field with the valid names,
          # before any read. The price stays the same. SDK row types then hold only the
          # named fields. A longer URL fails at the edge before Xquik reads it. Pick only
          # the fields you need with `fields` & `omit`.
          fields: nil,
          # Fields to drop from each row, comma-separated. It takes the same names as
          # fields. With fields, it drops from the kept fields. A longer URL fails at the
          # edge before Xquik reads it.
          omit: nil,
          request_options: {}
        )
        end

        # @api private
        sig do
          params(client: XTwitterScraper::Client).returns(T.attached_class)
        end
        def self.new(client:)
        end
      end
    end
  end
end
