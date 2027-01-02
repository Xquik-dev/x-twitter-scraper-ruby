# Changelog

## Unreleased

- Enable `Idempotency-Key` generation by default on all non-GET/HEAD/OPTIONS/TRACE requests (including `POST`, `PUT`, `PATCH`, and `DELETE`) using a plain 36-character lowercase UUID v4, reused across automatic retries while preserving any caller-supplied key.

## 0.14.0 (2026-12-25)

This minor release changes JSON exports and JSON support attachments to return a `StringIO` as documented, instead of a parsed `Array` or `Hash`. Code written for the earlier parsed return value can break or behave silently wrong. Apps pinned to `~> 0.13.0` do not receive `0.14.0` automatically. Raise the pin to `~> 0.14.0` and run `bundle update x-twitter-scraper`.

### Breaking changes

* `extractions.export_results(id, format_: :json)`, `draws.export(id, format_: :json)`, `activity.export(format_: :json)`, and `support.attachments.download(id)` for JSON files now return a `StringIO` holding the exact text the server sent.
* Through 0.13.1, those calls returned a parsed `Array` or `Hash` with symbol keys, so the documented `export.read` raised `NoMethodError`.
* CSV, XLSX, and other formats returned a `StringIO` before and do not change.
* Old code expecting an `Array` can keep running without raising an error. On a `StringIO`, `rows.size` returns the byte count instead of the row count, and `rows.each` iterates over raw text lines instead of parsed rows. Update those callers to read and parse the `StringIO`.

```ruby
# 0.13.1
rows = client.extractions.export_results(id, format_: :json)

# 0.14.0
rows = JSON.parse(client.extractions.export_results(id, format_: :json).read, symbolize_names: true)
```

## 0.13.1 (2026-12-24)

This patch release updates request-body handling on redirects to another scheme, host, or port and validates path parameters before a request is sent. Path parameters that are empty, `.`, or `..` raise `ArgumentError`, and requests with a body raise `APIConnectionError` on redirects to another scheme, host, or port for HTTP 301, 302, 307, and 308 on PUT, PATCH, and DELETE or HTTP 307 and 308 on POST.

* Path parameters that are empty, `.`, or `..` now raise `ArgumentError` before a request is sent.
* On a redirect to another scheme, host, or port, PUT, PATCH, and DELETE requests with a body raise `APIConnectionError` on HTTP 301, 302, 307, and 308, and POST requests with a body raise `APIConnectionError` on HTTP 307 and 308, without sending the redirected request. HTTP 303 turns any request into a bodyless GET, HTTP 301 and 302 do so for POST, and redirects to the same address or requests without a body are followed as before.

## 0.13.0 (2026-12-23)

This release adds webhook delivery replay, 6 compose writing and draft generation steps, and updated redirect header handling. It also raises the default request timeout to 80 seconds and adds every live X (Twitter) API field shipped since 0.12.0.

### Breaking changes

* Clients configured with a custom `base_url:` starting with `http://xquik.com` or `https://www.xquik.com` must use `https://xquik.com/api/v1`. Requests sent to those addresses raise `AuthenticationError` (HTTP 401). The default base URL is not affected.
* `FootballScheduleGame.new` requires `rankings:`, which the API now returns for each game. Code that builds one by hand must pass it.
* `DraftListResponse#drafts` returns `Array<DraftDetail>` with a required `updated_at` timestamp instead of `Array<Draft>`. Both `is_a?(Draft)` and `case ... in Draft` are `false` for listed drafts, so code that builds `DraftListResponse` by hand or matches `Draft` must use `DraftDetail`.
* `AccountConnectionAttemptRetrieveResponse::RequiresEmailCode`, `AccountCreateResponse::XAccountConnectionChallenge`, and `AccountReauthResponse::XAccountConnectionChallenge` now require `challenge_id:`. Code that builds an email challenge model by hand must pass it.
* `Monitors::KeywordCreateParams`, `Monitors::KeywordUpdateParams`, and keyword monitor response models now type `event_types` with `KeywordEventType` instead of `EventType`. Pass only the 10 supported tweet events from `KeywordEventType.values` so Sorbet and RBS checks pass.
* `ComposeCreateResponse` adds `ComposeWritingResult` and `ComposeGenerationResult` variants. Code that matches exhaustively on `client.compose.create` responses or reads `next_step` without checking the variant under Sorbet or RBS must handle the new variants.

### Features

* `client.webhooks.replay` replays past deliveries for an active signed HTTPS webhook within a 30-day window. Pass `from`, `to`, `status` as `:exhausted`, `:delivered`, or `:all`, and optional `event_types` through `WebhookReplayParams`. It returns `WebhookReplayResponse`.
* `client.compose.create` adds the `:generate`, `:reply`, `:quote`, `:humanize`, `:thread`, and `:hooks` steps, plus `generate` and `candidate_count` on `:compose` and `:refine`. `ComposeCreateResponse` adds `ComposeWritingResult`, `ComposeGenerationResult`, `ComposeVerifiedDraft`, `ComposeOriginalScores`, and `ComposeDetectorScores`.
* `CommunityMemberPreview` and `X::CommunityRetrieveInfoResponse` facepile previews add optional `username`.
* `X::TweetListResponse` returned by `client.x.tweets.list` adds optional `failed_ids` and `unprocessed_ids` for uncharged post IDs that failed to load or were skipped when credits ran out.
* `client.x.tweets.list_top` accepts `page_budget_ms` and sends `x-xquik-page-budget-ms` to limit the time spent on one page.
* `AccountConnectionAttemptRetrieveResponse::Failed` adds optional `retry_after_ms`, and `AccountConnectionChallengeSubmitResponse` adds optional `challenge_id`.
* `EventDetail` adds optional `author_id`, `author_username`, `post_id`, and `post_url` for post events.
* `KeywordEventType.values` lists the 10 tweet events a keyword monitor supports.
* `UserProfile` and `Community::Creator` add optional `work_experience`. Each entry includes `title`, `company_name`, `employment_type`, `location`, `description`, `start_month`, `start_year`, `end_month`, `end_year`, `company_image`, and `company_user`. A current role has no `end_month` or `end_year`.
* These 14 X read page models add optional `next_step`, which says how to get the next page and reads `nil` on a last page: `PaginatedTweets`, `PaginatedUsers`, `CommunityPage`, `TweetAnalysisPage`, `PaginatedLists`, `PaginatedCommunityNotes`, `PaginatedJobs`, `PaginatedUserIds`, `SportsGamePosts`, `X::BookmarkRetrieveFoldersResponse`, `X::DmRetrieveHistoryResponse`, `X::SpaceSearchResponse`, `XGetNotificationsResponse`, and `XGetTrendsHistoryResponse`.
* `Error` adds `next_step`, `parameter`, `required`, `required_permission`, `required_scope`, `allowed_fields`, `field_errors`, and `skipped`, along with `Error::RequiredScope` and `Error::FieldError`. `Error::Error::StructuredError` adds `reason` and `next_step`. `Error::Error::LegacyErrorCode` and `Error::Error::StructuredError::Code` expand to cover all current API error codes.
* Requests now time out after 80 seconds by default, up from 60, because some API reads take longer than a minute to answer. Passing `timeout:` works as before.
* `SearchTweet`, `EmbeddedTweet`, and `X::TweetDetail` add optional `community_unavailable` when X shows no Community for a post, with X's reason in `reason`.
* Each `FootballScheduleGame` returned by `client.x.sports.list_games` adds `rankings`, the teams X ranks in its college football poll with their `rank`, where 1 is the top. It is empty when X ranks neither team and for the NFL.

### Bug fixes

* When following a redirect to a different address, the client sends the redirected request without the headers tied to the configured address. Redirects to the same address keep working as before.
* `client.compose.create` now resolves a plain Ruby `Hash` `body:` by `step` and converts snake_case keys such as `call_to_action` and `media_type` to API camelCase names.
* `client.guest_wallets.retrieve_status` and `client.guest_wallets.topup` now send credentials when you initialize the client with `bearer_token:` instead of `api_key:`.

### Documentation

* Updated `README.md` with X (Twitter) API pricing, TwitterAPI.io migration routes, prepaid Guest Wallets, 21-route direct MPP HTTP 402 coverage, remote MCP setup, rate limits, support ticket examples, and refreshed trust and usage numbers.
* Updated `CITATION.cff`, `SECURITY.md`, `CONTRIBUTING.md`, and `x_twitter_scraper.gemspec` with current package metadata, release guidance, and security notices.
* Updated extraction doc comments and RBI signatures to note that one result page holds up to 10,000 results.

### Chores

* Added `.github/workflows/publish-gem.yml` with separate `test` and `publish` jobs to publish tagged `v*` releases through RubyGems OIDC Trusted Publishing.
* Hardened `bin/release-local` to run in Bash privileged mode with tracing off, keep secrets unexported under an inherited `allexport`, and require a passing `xquik-local-checks` status on the exact release commit.
* Updated `addressable` to `2.10.0` in `Gemfile.lock` for WebMock.

## 0.12.0 (2026-11-18)

[Full changelog from v0.11.0 to v0.12.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.11.0...v0.12.0)

This release adds the 76 operations the API served and the Ruby SDK lacked, so the SDK now covers every operation it can reach with an API key. `scripts/scaffold_operations.rb` wrote each one from the API spec.

### Breaking changes

* `UserRetrieveBatchResponse.new` requires `not_found_ids:` and `suspended_ids:`, which the API now always returns. Code that builds one by hand must pass both. Reading a response keeps working.
* `Model#to_yaml` writes a `Time` field as an ISO 8601 string, as `to_json` and each request now do, in place of a YAML timestamp.

### Features

* `client.activity` lists the account's activity log, reads 1 activity's full record and exports the log as a CSV, Excel, JSON, Markdown, PDF or text file. `export` returns the file as a `StringIO`. `since` and `until_` take a `Time` or an ISO 8601 `String`, as Python takes a `datetime` or a `str`.
* `events.stream` reads the account's monitor events as server-sent events. It returns an `XTwitterScraper::Internal::Stream` that yields 1 `Event` per message and skips the idle comments. Pass `last_event_id` to resume after an event, and `look_back: true` to also get events saved late.
* `monitors.posts` creates, reads, updates, lists and deletes post monitors, and `retrieve_metrics` returns a post monitor's hourly numbers. `monitors.upsert_by_username` creates an account monitor or updates the one that exists.
* `extractions.cancel` stops an active extraction without charging or saving rows. `webhooks.create_telegram_link` returns a link that connects a Telegram chat to the account's monitor events.
* `x.tweets.bookmark`, `x.users.block` and `x.users.mute` add and remove bookmarks, blocks and mutes through a connected account. `x.dm.delete_message` deletes a direct message.
* `x.spaces`, `x.sports`, `x.jobs`, `x.broadcasts` and `x.community_notes` read Spaces, football games, job listings, broadcasts and Community Notes contributors.
* `x.communities` adds `find`, `list_popular`, `list_suggested`, `list_topics`, `retrieve_analytics` and `search_members`, and `x.communities.media` lists a community's media posts.
* `x.tweets` adds `list_top`, `embed`, `get_hidden_replies`, `get_insights`, `get_retweeter_ids`, `check_repost`, `get_subtitles`, `translate` and `resolve_links`.
* `x.users` adds `retrieve_batch_tweets`, `retrieve_affiliates`, `retrieve_articles`, `retrieve_follower_audit`, `retrieve_follower_ids`, `retrieve_following_ids`, `retrieve_highlights`, `retrieve_insights`, `retrieve_list_memberships`, `retrieve_lists`, `retrieve_live`, `retrieve_shadowban`, `retrieve_similar`, `retrieve_subscriptions` and `translate_bio`.
* `x.lists` adds `retrieve` and `retrieve_search`, and `x` adds `get_hashflags`, `get_news_story_versions`, `search_places`, `autocomplete_search`, `get_trends_history` and `get_trend_locations`.
* `UserRetrieveBatchResponse` and `BatchUserTweets` keep `unavailable_ids` and add `not_found_ids` and `suspended_ids`, which name the subsets of it that X answered as deleted or suspended. `BatchUserTweets` also adds `protected_ids`, the subset whose posts only approved followers see.

### Bug fixes

* A union field reads the value the API sent when an earlier variant can't take it. An `activity.list` row whose `results` or `credits` is an empty or non-numeric string no longer raises `ConversionError`, and neither does `since_time` or `until_time` on the extraction params when set to Unix seconds.
* A nested model whose last field fails to parse no longer fails the field that holds it. Reading the failed field still raises.
* A `Time` in a query or a JSON body goes out as ISO 8601, such as `2026-10-21T00:00:00Z`, which the API reads. The client sent `2026-10-21 00:00:00 UTC` before, which the API refused for `sinceTime` on extractions and dropped for `since` on the activity log.

## 0.11.0 (2026-11-17)

[Full changelog from v0.10.6 to v0.11.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.10.6...v0.11.0)

This release adds connect links and the fields the API added since 0.10.6. Each connect link names the API key that made it, so you can list the links a leaked key made and revoke them. The 8 breaking changes below rename 1 attribute, widen what `x.accounts.reauth` returns, move events and webhooks to a new event type enum, make 10 response readers nilable, narrow 2 compose score readers, and remove 1 field, 1 enum value and 8 request filters the API never served.

### Breaking changes

* `XAccount` and `XAccountDetail` name `connected_at`, the connection time the API documents, in place of the earlier timestamp attribute. The Python, Go, TypeScript, Java and Kotlin SDKs already name it. Read `connected_at` instead.
* `x.accounts.reauth` returns the same 3 shapes as `x.accounts.create`. You get a `SanitizedXAccount` once sign-in ends, an `XAccountConnectionAttemptPending` while it runs, or an `XAccountConnectionChallenge` when X asks for an email code. `AccountReauthResponse::Health` still names the health values. Code that checked `is_a?(AccountReauthResponse)` should match on the 3 variants.
* The tweets in `styles.get_performance` no longer name `created_at`, which the API never served on that route.
* The cost estimate sources list `:likeCount` in place of `:posts`, as the API returns.
* The compose score readers match what the API returns. `ComposeScoreResult#total_checks` is typed as 1 in place of 9, and `EngagementMultiplier#multiplier` reads "Source default. Production value can vary." in place of "Production weight not published by X".
* `x.tweets.get_replies`, `x.users.retrieve_likes`, `x.users.retrieve_media` and `x.users.retrieve_mentions` no longer take `card_name`, `exclude_source`, `geocode`, `near`, `news`, `safe`, `source` or `within`, which the API ignored on those reads. A call that still passes one keeps working, but Sorbet and RBS checks now refuse it.
* Events and webhooks use `StreamEventType`, a 40-value enum that adds the 10 `post.*` types, in place of `EventType`. `Event#type`, `EventDetail#type`, `Webhook#event_types` and `WebhookCreateResponse#event_types` return its values, and `events.list(event_type:)`, `webhooks.create(event_types:)` and `webhooks.update(event_types:)` take them.
* 10 response readers can now return nil. 9 come from routes that answer in 2 shapes. A dry run of `extractions.run` answers with the estimate and a real run with the job, so `ExtractionRunResponse` `allowed`, `credits_available`, `credits_required`, `estimated_results` and `source` are nilable. A challenge submit answers with the account, or with `requires_email_code` and no account fields, so `AccountConnectionChallengeSubmitResponse` `created_at`, `health`, `x_user_id` and `x_username` are nilable and `status` adds `:requires_email_code`. `BookmarkRetrieveFoldersResponse::Folder#name` is nilable because the API spec makes it optional.

### Features

* `x.account_connection_links` creates, reads, revokes and lists connect links, pages where a person connects an X account with no Xquik signup. Each call takes a Full access API key holding `connectsXAccounts`. Each `XAccountConnectionLink` carries `api_key_id`, the API key that made it, or nil when a dashboard session made it. With `list`, find the links a leaked key made and revoke them.
* `PaginatedTweets` and `PaginatedUsers` carry `end_reason`, a `CoverageEndReason` present on a last page that X cut short. `:stalled` means X returned no new results 2 times in a row, so the list may hold more. Read it again later without `cursor`.
* `TweetAnalysisPage` carries `unprocessed_ids`, the IDs of the posts or texts the time ran out for. Send them again in `tweet_ids`, or those texts in `texts`. They cost nothing.
* Every request sends `X-Xquik-SDK: ruby` beside the existing headers, so Xquik can count Ruby SDK requests.
* `TweetAnalysisParams` and the 6 `x.analysis` methods take `queries`, `usernames` and `list_ids`, which join several searches, accounts or Lists into 1 search, and `thread_of`, `replies_by`, `media_by` and `liked_by`, which analyze 1 post's thread or 1 account's replies, media or likes.
* `x.analysis` adds the 6 AI analysis methods, `brand`, `classify`, `market_signals`, `news`, `sentiment` and `viral_score`. Each takes `TweetAnalysisParams`, with post IDs, your own texts or a search, and returns `TweetAnalysisPage` with each post's answers and their totals. `topic` keeps only posts about a topic and `image_shows` keeps only posts whose photos show something. The page reports either filter's cutoff and counts in `topic_filter` or `image_filter`. Send 1 of the 2 per call.
* `PaginatedTweets` adds `hidden_timeline`, present on an empty last page when X shows the account's timeline to nobody, so the page doesn't mean the account posted nothing.
* Follower, following, verified follower, list member and list follower pages add `window_complete`, present on the last page of an empty list whose profile counts 0 accounts in it.
* A community info creator always carries `verified`, also when it is a full profile.
* `x.users.retrieve_mentions` takes `own_threads`. With `replies: "exclude"`, `own_threads: "exclude"` also leaves out replies to the author's own posts.
* Replies diagnostics add the `REPORTED_HELD` stop reason, which a strategy returns once the read holds every reply X reports.
* `x.bookmarks.list` and `x.get_home_timeline` take `page_size`, 1 to 100 items per page.
* `MediaDownloadResponse` returns `no_media_tweet_ids`, the posts with no media to save, and `failed_tweet_ids`, the posts Xquik couldn't read. Neither is charged.
* Params types name 343 optional query fields the API accepts on 32 methods, such as `min_likes` on the tweet list methods and `post_monitor_id` on `events.list`. Each is sent under its API name.
* Extraction tool types gain `:user_affiliates`.
* `x.accounts.create` and `x.accounts.reauth` take a `connection_attempt_id` you generate. Read the attempt's status with it, even if the response never reaches you.
* A successful connection attempt names the connected account's `account_id`.
* The 5 relationship list methods, `x.users.retrieve_followers`, `retrieve_following`, `retrieve_verified_followers`, `x.lists.retrieve_followers` and `retrieve_members`, return `UserListPage`, which names `scan_limit`, or the coverage response with its `diagnostic`. Both still subclass `PaginatedUsers`, so `is_a?(PaginatedUsers)` and every earlier reader keep working.
* `drafts.create` returns `DraftCreateResponse`, a `DraftDetail` that names `ignored_fields`, the fields the request sent that the route does not read.
* Enums gain the values the API now serves. Write actions gain `:block`, `:bookmark`, `:delete_dm`, `:mute`, `:unblock`, `:unbookmark` and `:unmute`. `EventType` gains the deleted post, live video, Space, following, follower and count events. `Locale` gains `:zh`, `:ja` and `:ko`. Event monitor types gain `:post`. Extraction query types gain `:relevance`, and extraction statuses gain `:pending` and `:canceled`. Monitor pause reasons gain `:x_account_protected` and `:insufficient_credits`. Reply stop reasons gain `:partial_view`, `:window_covered` and `:window_passed`.

### Bug fixes

* `min_faves` on the 9 tweet list methods, such as `x.tweets.search` and `x.users.retrieve_tweets`, is sent as `minLikes`, the name the API documents. It stays as a deprecated alias of `min_likes`, so calls that pass it keep working. When a call passes both, the later one wins.

## 0.10.6 (2026-10-14)

[Full changelog from v0.10.5 to v0.10.6](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.10.5...v0.10.6)

The API and its behavior are the same as in 0.10.5.

### Documentation

* The README uses sentence case headings, active voice and whole sentences. Its facts, links and legal lines stay the same.

### Chores

* 24 development and test gems move to their latest stable release. The 3 runtime dependencies stay the same.

## 0.10.5 (2026-10-13)

[Full changelog from v0.10.4 to v0.10.5](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.10.4...v0.10.5)

### Documentation

* The README title is now "X API & Twitter API Ruby SDK by Xquik".
* The README says near the top what Xquik is, how it bills and that it is not affiliated with X Corp.
* Doc comments use the current price. An active monitor costs 30 credits per hour.
* The gem page gains a description and links to the docs, the changelog and the issue tracker.

## 0.10.4 (2026-08-21)

Full Changelog: [v0.10.3...v0.10.4](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.10.3...v0.10.4)

### Documentation

* Remove repeated SDK copy and repair public links.

## 0.10.3 (2026-08-21)

Full Changelog: [v0.10.2...v0.10.3](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.10.2...v0.10.3)

### Documentation

* tighten SDK and contribution guidance

### Chores

* simplify repository comments and formatter output

## 0.10.2 (2026-08-20)

Full Changelog: [v0.10.1...v0.10.2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.10.1...v0.10.2)

### Documentation

* refine public Ruby SDK text ([#49](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/49)) ([3d79615](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/3d79615cf4c1acc0ec8a6272d684302fe43e60dc))

## 0.10.1 (2026-08-18)

Full Changelog: [v0.10.0...v0.10.1](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.10.0...v0.10.1)

### Chores

* update all dependencies ([#47](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/47)) ([ddbf4fb](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/ddbf4fba03e5bb673dce27baee0ab2f52ac384b8))

## 0.10.0 (2026-08-12)

Full Changelog: [v0.9.1...v0.10.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.9.1...v0.10.0)

### Features

* **api:** sync public contracts ([b7fafe0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/b7fafe0efcf6b27464565ca4c54159c2276cb58a))

## 0.9.1 (2026-08-11)

Full Changelog: [v0.9.0...v0.9.1](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.9.0...v0.9.1)

### Features

* **api:** api update ([287b467](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/287b46763e0eb97c1f9f1b8ba61aabe77e2f70c3))

## 0.9.0 (2026-08-11)

Full Changelog: [v0.8.0...v0.9.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.8.0...v0.9.0)

### Features

* **api:** api update ([2647a56](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/2647a56dbde8e668cc71e0fb233b1b86857c1e0f))

## 0.8.0 (2026-08-11)

Full Changelog: [v0.7.3...v0.8.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.7.3...v0.8.0)

### Features

* **api:** api update ([b854ae2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/b854ae2f7bbfc3891ed68f224c4e09f9aaca56d4))

## 0.7.3 (2026-08-11)

Full Changelog: [v0.7.2...v0.7.3](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.7.2...v0.7.3)

### Chores

* **deps-dev:** bump rubocop from 1.88.2 to 1.89.0 ([#41](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/41)) ([9b7fa8f](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/9b7fa8fd6415bd088cd3cf0ca3af3c8c6f1ff5bb))

## 0.7.2 (2026-08-11)

Full Changelog: [v0.7.1...v0.7.2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.7.1...v0.7.2)

### Chores

* **deps:** bump github/codeql-action/upload-sarif from 4.37.1 to 4.37.3 ([#33](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/33)) ([c0a1466](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/c0a1466169e6ee705fc47cdfafed0937ce33a910))

## 0.7.1 (2026-08-03)

Full Changelog: [v0.7.0...v0.7.1](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.7.0...v0.7.1)

## 0.7.0 (2026-07-31)

Full Changelog: [v0.6.1...v0.7.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.6.1...v0.7.0)

### Features

* **api:** add complete reply extraction, rich response contracts, and compatible typed account outcomes ([#28](https://github.com/Xquik-dev/x-twitter-scraper-ruby/pull/28)) ([f638d05](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/f638d05a1a633c223f2683a64abc1dbab233af6a))

## 0.6.1 (2026-07-30)

Full Changelog: [v0.6.0...v0.6.1](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.6.0...v0.6.1)

## 0.6.0 (2026-07-29)

Full Changelog: [v0.5.7...v0.6.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.7...v0.6.0)

### Features

* **api:** api update ([d172abc](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/d172abc0808630d97fdf92e38903f60519a34ae1))
* **api:** api update ([7696e0c](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/7696e0cb8c594b5c71fe1813dc84012100afb3fc))

## 0.5.7 (2026-07-28)

Full Changelog: [v0.5.6...v0.5.7](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.6...v0.5.7)

### Chores

* **deps:** bump actions/checkout from 6.0.2 to 7.0.1 ([#22](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/22)) ([6dac448](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/6dac44882cefffee705e4dbf465f03983ca4cdc4))
* **deps:** bump ruby/setup-ruby from 1.306.0 to 1.319.0 ([#23](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/23)) ([d4137aa](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/d4137aadaaa8ac17c3b7bd425106b094951d9870))

## 0.5.6 (2026-07-24)

Full Changelog: [v0.5.5...v0.5.6](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.5...v0.5.6)

## 0.5.5 (2026-07-24)

Full Changelog: [v0.5.4...v0.5.5](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.4...v0.5.5)

### Chores

* enforce OpenSSF Gold quality gates ([dc973e5](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/dc973e5f93912093a4cde5ec3f3d6d20b8ddd4bc))


### Documentation

* clarify repository discovery ([7e544dd](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/7e544dd85f976165cb2a5ff46af65186743aafcd))

## 0.5.4 (2026-07-23)

Full Changelog: [v0.5.3...v0.5.4](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.3...v0.5.4)

### Documentation

* map common X data tasks ([#15](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/15)) ([754411a](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/754411a6aa38dfff58a29957258d2639a2b261ed))

## 0.5.3 (2026-07-22)

Full Changelog: [v0.5.2...v0.5.3](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.2...v0.5.3)

### Bug Fixes

* keep built gem for publication verification ([#13](https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues/13)) ([8a81835](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/8a81835e81fc4e0ff87dc060fe703172ed1e7cd7))

## 0.5.2 (2026-07-22)

Full Changelog: [v0.5.1...v0.5.2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.1...v0.5.2)

## 0.5.1 (2026-07-22)

Full Changelog: [v0.5.0...v0.5.1](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.5.0...v0.5.1)

### Chores

* sync generated SDK contracts ([855299c](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/855299c5db85833679c9377a9ba90b1c349d5a44))
* verify final public contract ([b91af35](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/b91af355fc06443c5fcacca4ad6ade560577ddf2))

## 0.5.0 (2026-07-22)

Full Changelog: [v0.4.5...v0.5.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.4.5...v0.5.0)

### Features

* **api:** propagate durable write actions ([b959adc](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/b959adc349d87f75be1dfb858c92479c637588d8))
* **api:** propagate production write-action contract ([b433f8d](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/b433f8d824bcb1ca60592d21d9f90b8baa79878a))
* **stlc:** configurable CI runner and private-production-repo support in workflow templates ([9ad8d7c](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/9ad8d7c87cdd91232cf5ba76a5f5022d43cb7348))


### Bug Fixes

* **client:** elide content type header on requests without body ([b0186db](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/b0186db54e9074f563ae6528506fbd12d607d607))


### Chores

* **deps:** support connection_pool 3 ([ad578c2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/ad578c2453ff451f3317606f542baa491267a250))

## 0.4.4 (2026-07-14)

Full Changelog: [v0.4.3...v0.4.4](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.4.3...v0.4.4)

### Features

* regenerate the SDK from the finalized API contract
* add guest wallets, credit top-ups, keyword monitors, webhook resume, account challenges, and write-action status
* refresh current read and write request and response types

### Security

* retain OIDC trusted publishing and immutable GitHub Actions pins

## 0.4.3 (2026-07-14)

Full Changelog: [v0.4.2...v0.4.3](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.4.2...v0.4.3)

### Bug Fixes

* identify the gem author as Xquik in published package metadata
* declare base64 as a runtime dependency for Ruby 4 clean installs

## 0.4.2 (2026-07-14)

Full Changelog: [v0.4.1...v0.4.2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.4.1...v0.4.2)

### Security

* pin trusted publishing actions to immutable commits
* build before requesting OIDC credentials and protect release tags
* remove the legacy long-lived credential release path
* update audited development dependencies

## 0.4.1 (2026-05-10)

Full Changelog: [v0.4.0...v0.4.1](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.4.0...v0.4.1)

### Bug Fixes

* expose RubyGems license, issue tracker, changelog, and funding metadata

## 0.4.0 (2026-04-22)

Full Changelog: [v0.3.0...v0.4.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.3.0...v0.4.0)

### Features

* **api:** api update ([57ca5de](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/57ca5deef4ab9b670bc0e143c00639a8c3da1258))
* **api:** api update ([21e1e0f](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/21e1e0f3791b791ab09f8982edaae123ba8d45a1))
* **api:** api update ([c053ff2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/c053ff2fdc9a671ff1a6d6596a97d1ebb8a33eb2))
* **api:** api update ([f9c02a4](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/f9c02a49240130a307fcbd1cfbcfaf999966fb06))
* **api:** api update ([89e3ff5](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/89e3ff5905185e6223233618819d6dc87a2e87d7))
* **api:** api update ([dbe6467](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/dbe6467a33987dcd3a65b78bfefca13b5123ae63))
* **api:** api update ([279a416](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/279a416215ad266661cac5edd02e821e2f701d60))


### Bug Fixes

* **ci:** pin rubygems/configure-rubygems-credentials to v1.0.0 ([7d2cde5](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/7d2cde520114bba9680b2c98fbe699f75f9b5c04))
* set homepage to docs.xquik.com, add documentation_uri to gemdocs ([0f8e806](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/0f8e806ff20df4700054a7df0e17aa89e2da4859))


### Chores

* update SDK settings ([301d2a6](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/301d2a616dfaf7c4ac15798a7463ecd3ef2770eb))

## 0.3.0 (2026-04-01)

Full Changelog: [v0.2.0...v0.3.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.2.0...v0.3.0)

### Features

* **api:** api update ([f86e402](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/f86e4024943bd72605879352d377f1a9527ce8c6))

## 0.2.0 (2026-04-01)

Full Changelog: [v0.1.0...v0.2.0](https://github.com/Xquik-dev/x-twitter-scraper-ruby/compare/v0.1.0...v0.2.0)

### Features

* **api:** api update ([4e8766f](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/4e8766f1c8edd3f7b904cb872cb9f64730a22bbb))
* **api:** api update ([f369f70](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/f369f7059ec0bd763d044a04cce27151250824ff))


### Bug Fixes

* align path encoding with RFC 3986 section 3.3 ([d0e93ac](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/d0e93acfd96cb7047474040f98670748b5ff0b99))
* variable name typo ([235ba6c](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/235ba6ca1454d0617616c3f173de819df657dd93))


### Chores

* update SDK settings ([323c79a](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/323c79ae37c1a89db3bcafdb703da447e8c3f9e1))

## 0.1.0 (2026-03-30)

### Features

* **api:** api update ([772ffdd](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/772ffdd682ee96f94334441b9fc5b1e109559993))
* **api:** api update ([bce31f2](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/bce31f2f5ed3a264a7047afc6ca7a64db6ab89ca))
* **api:** api update ([5447472](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/5447472f851835b211ec00905aad03e1400a0992))


### Chores

* update SDK settings ([8aec940](https://github.com/Xquik-dev/x-twitter-scraper-ruby/commit/8aec9408a6db6ec1ca72357e6102d8b85534fc41))
