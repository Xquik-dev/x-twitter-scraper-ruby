# Twitter Ruby SDK, X (Twitter) API gem & Twitter scraper by Xquik

[![Framer builds a tweet ticker with Xquik](https://img.youtube.com/vi/4UOSpoOoC3Y/maxresdefault.jpg)](https://youtu.be/4UOSpoOoC3Y?t=367)

[Watch Framer build a tweet ticker with Xquik from 6:07](https://youtu.be/4UOSpoOoC3Y?t=367).
This Ruby Twitter gem calls the Xquik X (Twitter) REST API.
It is a typed Ruby client for the Xquik X (Twitter) data API.

Search tweets and posts with this Twitter Ruby SDK, Twitter scraper, and tweet scraper.
Run Twitter search, scrape tweets, and export Twitter followers.
Monitor X (Twitter) account updates and manage X webhooks.

Xquik is the cheapest X (Twitter) API and Twitter scraper service regardless of rival list prices, billed per unique, delivered, filter-matching result.
Pay-as-you-go (PAYG) top-ups cost USD 0.00015 per result, and Business plans drop that rate to USD 0.00012.
Empty searches, failed calls, duplicates, and filtered-out rows cost 0 credits.
Xquik offers no free tier on xquik.com or marketplaces.
Public reads need no X developer account and no connected X account.
Posting and other writes need a connected X account.

Xquik is the world's fastest and cheapest X (Twitter) scraper service with the most complete X (Twitter) data.
Most other Apify Actors charge before filtering or deduplication.
Xquik charges only for delivered, unique, filter-matching results and never pads rows.
Xquik is independent and not affiliated with X Corp.

<!-- trust:win:start -->

The Xquik REST API read 45 tweets per second on 2026-10-15. That cost $0.00015 per tweet. The fastest of 4 rival Actors read 12.5 per second. The cheapest cost $0.000173 per tweet. [Compare each run](https://xquik.com/en/benchmarks#benchmark-x-tweet-scraper). Most rival Actors charge before they filter or drop repeats. Xquik charges only for delivered, unique, filter-matching results.

<!-- trust:win:end -->

## Install the X (Twitter) API Ruby gem

The SDK requires Ruby 3.2.0 or later.

Add the gem to your `Gemfile`.

```ruby
gem "x-twitter-scraper", "~> 0.14.0"
```

A new minor version can break code, so read the [release notes](https://github.com/Xquik-dev/x-twitter-scraper-ruby/releases) first, then raise the `Gemfile` pin and run `bundle update x-twitter-scraper`.

Or add it from a terminal.

```sh
bundle add x-twitter-scraper
```

## Scrape tweets with the Twitter Ruby client

Sign up at [dashboard.xquik.com/en/signup](https://dashboard.xquik.com/en/signup).
Create an Xquik X (Twitter) API key in the [Xquik dashboard](https://dashboard.xquik.com/en/api-keys).
Export that Xquik X API key as `X_TWITTER_SCRAPER_API_KEY`.

```ruby
require "bundler/setup"
require "x_twitter_scraper"

x_twitter_scraper = XTwitterScraper::Client.new(
  api_key: ENV["X_TWITTER_SCRAPER_API_KEY"] # Optional. The client reads this variable.
)

response = x_twitter_scraper.x.tweets.search(q: "from:elonmusk", limit: 10)

puts(response)
```

Next, read the [Ruby SDK guide](https://docs.xquik.com/sdks/ruby), [REST API reference](https://docs.xquik.com/api-reference/overview), [MCP guide](https://docs.xquik.com/mcp/overview), or [RubyGems page](https://rubygems.org/gems/x-twitter-scraper).

## Migrate from TwitterAPI.io in Ruby

TwitterAPI.io permanently discontinued its API on 2026-12-19 and now returns HTTP `410` (`service_discontinued`).
Migrate TwitterAPI.io Ruby and Rails workloads to this typed Ruby X (Twitter) API gem with the same `x-api-key` authentication model and `next_cursor` pagination.
Xquik is the cheapest active TwitterAPI.io alternative regardless of rival list prices, at USD 0.00015 per unique, delivered, filter-matching result.
Empty searches, failed calls, and filtered-out rows cost 0 credits.

`client.x.tweets.search` accepts `limit`, while timeline and follower reads such as `client.x.users.retrieve_tweets` and `client.x.users.retrieve_followers` accept `page_size`.

| Discontinued TwitterAPI.io route | Xquik Ruby SDK call | REST route |
| --- | --- | --- |
| `GET /twitter/tweet/advanced_search` | `client.x.tweets.search(q: q, limit: 20)` | `GET /x/tweets/search` |
| `GET /twitter/user/info` | `client.x.users.retrieve(username)` | `GET /x/users/{id}` |
| `GET /twitter/user/last_tweets` | `client.x.users.retrieve_tweets(username, page_size: 20)` | `GET /x/users/{id}/tweets` |
| `GET /twitter/user/followers` | `client.x.users.retrieve_followers(username, page_size: 50)` | `GET /x/users/{id}/followers` |
| `POST /twitter/create_tweet_v2` | `client.x.tweets.create(account: account, text: text, idempotency_key: SecureRandom.uuid)` | `POST /x/tweets` |

```ruby
require "securerandom"
require "x_twitter_scraper"

client = XTwitterScraper::Client.new

# Search tweets using q and limit.
search_page = client.x.tweets.search(q: "from:NASA", query_type: :Latest, limit: 20)

# Read timelines and followers using page_size.
timeline = client.x.users.retrieve_tweets("NASA", page_size: 20)
followers = client.x.users.retrieve_followers("NASA", page_size: 50)

# Write actions require a connected X account and a unique UUID v4 Idempotency-Key.
client.x.tweets.create(
  account: "@your_connected_account",
  text: "Hello from Xquik.",
  idempotency_key: SecureRandom.uuid
)

puts(search_page)
puts(timeline)
puts(followers)
```

Read the [TwitterAPI.io migration guide](https://docs.xquik.com/alternatives/twitterapi-io) or the [official X API migration guide](https://docs.xquik.com/alternatives/x-api).

## Guest wallets, direct MPP, and remote MCP

### Prepaid guest wallets (accountless access)

Prepaid [Guest Wallets](https://docs.xquik.com/guides/guest-wallets) provide accountless access from USD 10 to USD 250 with no signup or Xquik account.
A guest wallet covers eligible public reads including `GET /x/tweets/search`, user timelines, followers, following, replies, threads, profiles, communities, lists, trends, articles, and AI analysis at USD 0.00015 per credit on top-ups.
Confirm the amount with the user before creating a checkout. A `401` or `402` response never starts a checkout.

Generate a cryptographically random UUID v4 `Idempotency-Key` with `uuidgen` before calling `POST /api/v1/guest-wallets`.

```sh
idempotency_key=$(uuidgen | tr '[:upper:]' '[:lower:]')
curl -fsS -X POST https://xquik.com/api/v1/guest-wallets \
  -H "Content-Type: application/json" \
  -H "Idempotency-Key: $idempotency_key" \
  -d '{"amount_minor": 1000, "currency": "usd"}'
```

Or create, poll, search, and top up through the Ruby gem.
Store both the returned `api_key` and the creation `Idempotency-Key` in a secret manager, and share only `checkout_url` with the user.

```ruby
require "securerandom"
require "x_twitter_scraper"

create_idempotency_key = SecureRandom.uuid
anon_client = XTwitterScraper::Client.new(api_key: nil)
checkout = anon_client.guest_wallets.create(
  amount_minor: 1000,
  currency: :usd,
  idempotency_key: create_idempotency_key
)
# Store checkout.api_key and create_idempotency_key as secrets.
# Share only checkout.checkout_url with the user.
puts(checkout.checkout_url)

guest_client = XTwitterScraper::Client.new(
  api_key: ENV.fetch("X_TWITTER_SCRAPER_GUEST_KEY")
)

wallet = guest_client.guest_wallets.retrieve_status
if wallet.usable
  page = guest_client.x.tweets.search(q: "from:NASA", limit: 10)
  puts(page)
end

# Top up an existing wallet with a new UUID v4 Idempotency-Key after user confirmation.
topup = guest_client.guest_wallets.topup(
  amount_minor: 2500,
  currency: :usd,
  idempotency_key: SecureRandom.uuid
)
puts(topup.checkout_url)
```

Direct REST requests also accept the guest key as `Authorization: Bearer <guest-key>`.
Keep guest keys and creation `Idempotency-Key` values out of source code, URLs, and logs.
No email recovery exists, and exact replay with the original `Idempotency-Key` is the only way to recover the initial key.

### Direct MPP HTTP 402 (21 fixed-price GET routes)

Direct [Machine Payments Protocol (MPP)](https://docs.xquik.com/mpp/machine-payments-protocol) calls pay per request over HTTP 402 with Tempo USDC (`charge` intent) and require no account or API key.
Direct MPP covers only the 21 fixed-price `GET` routes marked with `x-payment-info` in [`https://xquik.com/openapi.json`](https://xquik.com/openapi.json).

| Group | Direct MPP `GET` routes (21 total) | Price per call |
| --- | --- | --- |
| Tweets (3) | `/x/tweets/{id}`, `/x/tweets/{id}/translation`, `/x/tweets/{id}/embed` | USD 0.00015 |
| Articles (1) | `/x/articles/{tweetId}` | USD 0.00075 |
| Users, follows, and trends (4) | `/x/users/{id}`, `/x/followers/check`, `/x/trends`, `/trends` | USD 0.00015 |
| Communities, lists, broadcasts, and Spaces (6) | `/x/communities/{id}/info`, `/x/communities/{id}/analytics`, `/x/lists/{id}`, `/x/broadcasts/{id}`, `/x/spaces/{id}`, `/x/spaces/{id}/replay` | USD 0.00015 |
| Sports games (7) | `/x/sports/{league}/games`, `/x/sports/{league}/games/{id}`, `/x/sports/{league}/games/{id}/audience`, `/x/sports/{league}/games/{id}/box-score`, `/x/sports/{league}/games/{id}/plays`, `/x/sports/{league}/games/{id}/roster`, `/x/sports/{league}/games/{id}/player-props` | USD 0.00015 |

Direct MPP HTTP 402 never covers `GET /x/tweets/search`, user timelines (`GET /x/users/{id}/tweets`), replies, followers, writes, monitors, webhooks, or extractions.
Use a prepaid Guest Wallet or an Xquik API key for search and multi-page reads.
Follow the [MPP quickstart](https://docs.xquik.com/mpp/quickstart) for Tempo USDC setup.

### Remote MCP for AI agents

Use this Ruby REST SDK in Ruby applications, Rails jobs, and CLI scripts, and connect AI agents to the remote X (Twitter) MCP server at `https://xquik.com/mcp` over Streamable HTTP.
Code Mode exposes 4 tools (`docs`, `search`, `execute`, and `whoami`) to keep agent context small.

For Claude Code, add this configuration to `.mcp.json`.

```json
{
  "mcpServers": {
    "xquik": {
      "type": "http",
      "url": "https://xquik.com/mcp"
    }
  }
}
```

In Claude Code, run `claude mcp login xquik` or `/mcp` to sign in with OAuth 2.1, or pass `XQUIK_API_KEY`.

Codex CLI 0.147.0 or later connects to `https://xquik.com/mcp` with OAuth 2.1.

```sh
codex mcp add xquik --url https://xquik.com/mcp
codex mcp login xquik
```

For headless setups or Codex CLI builds older than 0.147.0, export `XQUIK_API_KEY` and pass `--bearer-token-env-var XQUIK_API_KEY` to `codex mcp add`.

Follow the [MCP guide](https://docs.xquik.com/mcp/overview) for Cursor, Windsurf, and Codex CLI setup (OAuth 2.1 or `XQUIK_API_KEY`).
Use `https://xquik.com/mcp?app=claude` for Claude OAuth 2.1, `https://xquik.com/mcp?app=chatgpt` for ChatGPT OAuth 2.1, and `https://docs.xquik.com/mcp` for public docs search.
Browse the full index at [Xquik llms.txt](https://xquik.com/llms.txt) and [docs llms.txt](https://docs.xquik.com/llms.txt).
AI agents can file bugs or feature requests through MCP or `client.support.tickets.create` (`POST /api/v1/support/tickets`). See [Create a support ticket](#create-a-support-ticket).

<!-- trust:start -->

## Benchmarks & usage

[![x-twitter-scraper downloads on RubyGems](https://img.shields.io/endpoint?url=https%3A%2F%2Fxquik.com%2Fbadges%2Frubygems-x-twitter-scraper.json)](https://rubygems.org/gems/x-twitter-scraper)
[![X (Twitter) API p99 server read time](https://img.shields.io/endpoint?url=https%3A%2F%2Fxquik.com%2Fbadges%2Frest-p99.json)](https://xquik.com/en/benchmarks#speed)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/13739/badge)](https://www.bestpractices.dev/projects/13739)

- 13,000+ downloads of x-twitter-scraper on RubyGems ([source](https://rubygems.org/gems/x-twitter-scraper)) <!-- trust:rubygems-x-twitter-scraper 13316 -->
- 24.2 s p99 REST server read time over 7 days, failures included ([source](https://xquik.com/en/benchmarks#speed)) <!-- trust:rest-p99 24197 -->
- This repo meets the OpenSSF Best Practices passing criteria ([source](https://www.bestpractices.dev/projects/13739)) <!-- trust:openssf-x-twitter-scraper-ruby 1 -->

Checked on 2026-12-28. See each number with its date & source on [xquik.com/en/benchmarks](https://xquik.com/en/benchmarks) or as [JSON](https://xquik.com/trust.json).

<!-- trust:end -->

## Scrape Twitter, export Twitter followers, and monitor accounts

| Task | REST route | Usage |
| --- | --- | --- |
| Search tweets without the X API | `GET /x/tweets/search` | Use keyword or advanced operator queries. |
| Read an X (Twitter) profile timeline | `GET /x/users/{id}/tweets` | Paginate bounded results. |
| Scrape Twitter followers | `GET /x/users/{id}/followers` | Use an extraction for complete datasets. |
| Scrape following accounts | `GET /x/users/{id}/following` | Pass `page_size` or use an extraction for complete datasets. |
| Read tweet replies or threads | `GET /x/tweets/{id}/replies`, `GET /x/tweets/{id}/thread` | Collect public conversations by post ID. |
| Export large X (Twitter) datasets | `POST /extractions` | Poll status, then download CSV, JSON, or XLSX results. |
| Download or upload media | `/x/media/*` | Use typed file helpers. Uploads require a connected X account and `idempotency_key`. |
| Monitor an account | `POST /monitors` | Deliver signed HMAC X (Twitter) webhook events. |
| Post a tweet or reply | `POST /x/tweets` | Requires a connected X account and `idempotency_key` (30 credits). |
| Send a direct message | `POST /x/dm/{userId}` | Requires a connected X account and `idempotency_key` (10 credits). |

## Usage

### Handle errors

The SDK raises an `APIError` subclass for connection failures and non-2xx responses.

```ruby
begin
  account = x_twitter_scraper.account.retrieve
rescue XTwitterScraper::Errors::APIConnectionError => e
  puts("Could not reach the server. Check the connection.")
  puts(e.cause)  # Underlying net/http exception.
rescue XTwitterScraper::Errors::RateLimitError => e
  puts("Rate limited. Retry later.")
rescue XTwitterScraper::Errors::APIStatusError => e
  puts("Request failed. Inspect the returned HTTP status.")
  puts(e.status)
end
```

| Cause            | Error type                 |
| ---------------- | -------------------------- |
| HTTP 400         | `BadRequestError`          |
| HTTP 401         | `AuthenticationError`      |
| HTTP 403         | `PermissionDeniedError`    |
| HTTP 404         | `NotFoundError`            |
| HTTP 409         | `ConflictError`            |
| HTTP 422         | `UnprocessableEntityError` |
| HTTP 429         | `RateLimitError`           |
| HTTP >= 500      | `InternalServerError`      |
| Other HTTP error | `APIStatusError`           |
| Timeout          | `APITimeoutError`          |
| Network error    | `APIConnectionError`       |

### Retries

The SDK retries connection errors, timeouts, and HTTP 408, 409, 429, and 5xx responses.
It uses exponential backoff with 2 retries by default.
Set `max_retries` to change or disable retries.

```ruby
# Change the client default.
x_twitter_scraper = XTwitterScraper::Client.new(
  max_retries: 0
)

# Override one request.
x_twitter_scraper.account.retrieve(request_options: {max_retries: 5})
```

### Timeouts

Requests time out after 80 seconds. Set `timeout` to change or disable this limit.

```ruby
# Change the client default.
x_twitter_scraper = XTwitterScraper::Client.new(
  timeout: nil
)

# Override one request.
x_twitter_scraper.account.retrieve(request_options: {timeout: 5})
```

Timeouts raise `XTwitterScraper::Errors::APITimeoutError` and follow the retry policy.

## BaseModel

All parameter and response objects inherit from `XTwitterScraper::Internal::Type::BaseModel` and support these operations.

1. Access known and unknown fields with `obj[:prop]`.
2. Destructure fields with `obj => {prop: prop}` or pattern matching.
3. Compare objects by their field values with `==`.
4. Print classes and instances in a readable format.
5. Convert values with `#to_h`, `#deep_to_h`, `#to_json`, or `#to_yaml`.

## Custom requests

Use `extra_query`, `extra_body`, or `extra_headers` under `request_options`.
Matching `extra_` values override documented parameters.

```ruby
value = "readme-example"

account =
  x_twitter_scraper.account.retrieve(
    request_options: {
      extra_query: {my_query_parameter: value},
      extra_body: {my_body_parameter: value},
      extra_headers: {"my-header": value}
    }
  )

puts(account[:my_undocumented_property])
```

Use `request` for undocumented endpoints. It keeps authentication and retries.

```ruby
response = x_twitter_scraper.request(
  method: :get,
  path: "x/tweets/search",
  query: {q: "from:NASA", limit: 1},
  headers: {"my-header": "value"}
)

puts(response[:tweets].length)
```

## Concurrency and connection pooling

Clients are thread-safe. Fork them only when no HTTP requests are in flight.
Each client pools at least 99 HTTP connections by default.
Reuse 1 client per application in most cases.
Requests wait when every connection is busy. This wait counts toward the request timeout.
Other SDK classes do not lock their data.

## Sorbet

The gem ships [RBI](https://sorbet.org/docs/rbi) definitions without `sorbet-runtime`.

Pass request hashes or typed parameter objects.

```ruby
x_twitter_scraper.x.tweets.search(q: "from:elonmusk", limit: 10)

params = XTwitterScraper::X::TweetSearchParams.new(q: "from:elonmusk", limit: 10)
x_twitter_scraper.x.tweets.search(**params)
```

### Enums

Tagged symbols replace [`T::Enum`](https://sorbet.org/docs/tenum) and stay plain Ruby symbols at runtime.

```ruby
# :en
puts(XTwitterScraper::AccountUpdateLocaleParams::Locale::EN)
```

Sorbet types the constant as `T.all(XTwitterScraper::AccountUpdateLocaleParams::Locale, Symbol)`.

Enum parameters accept constants or literal values.

```ruby
x_twitter_scraper.account.update_locale(
  locale: XTwitterScraper::AccountUpdateLocaleParams::Locale::EN,
  # …
)

x_twitter_scraper.account.update_locale(
  locale: :en,
  # …
)
```

## Versioning

This package follows [SemVer](https://semver.org/spec/v2.0.0.html). Version `0` releases may change APIs.

Changes to non-runtime `*.rbi` and `*.rbs` definitions are non-breaking.

## Pricing and plans

Xquik is the cheapest X (Twitter) API and Twitter scraper service regardless of rival list prices, billed per unique, delivered, filter-matching result.
Empty searches, failed calls, duplicates, invalid input, estimates, exports, and filtered-out rows cost 0 credits.
Xquik offers no free tier on xquik.com or on marketplaces such as Apify Store and RapidAPI.
Hosted Apify Actors require a paid Apify plan.

| Plan or option | Price | Included credits | Effective rate | Rollover |
| --- | --- | --- | --- | --- |
| Pay-as-you-go top-up | From USD 10 | 66,666 credits per USD 10 | USD 0.00015 per result | Credits never expire |
| Starter | USD 20 per month | 140,000 credits | USD 0.000143 per result (saves 4% versus PAYG) | Unused credits carry over |
| Pro | USD 99 per month | 770,000 credits | USD 0.000129 per result (saves 14% versus PAYG) | Unused credits carry over |
| Business | USD 199 per month | 1,670,000 credits (1.67M) | USD 0.00012 per result (saves 20% versus PAYG) | Unused credits carry over |

Each metered operation deducts from the same shared credit balance.

| Operation | Credits | PAYG rate |
| --- | --- | --- |
| Tweet, profile, follower, and reply reads | 1 credit per delivered result | USD 0.00015 |
| Trend reads (`/x/trends`, `/trends`) | 1 credit per request, however many trends it returns | USD 0.00015 per request |
| AI post analysis | 2 credits per analyzed post | USD 0.00030 |
| X Article read (`GET /x/articles/{tweetId}`) | 5 credits per call | USD 0.00075 |
| Direct messages, media uploads, and standard write actions | 10 credits per completed write. Each fresh X sign-in costs 10 credits, up to 2 sign-ins per write. Xquik refunds a failed sign-in, while a completed sign-in stays charged in `billing.signInCredits` even if X refuses the write. | USD 0.0015 |
| Tweets and replies (`POST /x/tweets`) | 30 credits text-only, plus 2 credits per started media MB | USD 0.0045 |
| Active account, post, or tweet monitor | 40 credits per active monitor-hour. Active account monitors check every 1 to 3 seconds for accounts that posted within 2 hours and about every 10 seconds for quieter accounts. Post monitors check every 2 to 4 seconds. Webhooks are included. | USD 0.006 per hour |
| Active keyword monitor | 60 credits per active monitor-hour. Keyword searches can take an hour or more between checks. Webhooks are included. | USD 0.009 per hour |
| Empty, failed, or filtered-out calls | 0 credits | USD 0 |

Compare X (Twitter) API cost in [X (Twitter) API pricing](https://docs.xquik.com/guides/billing) or manage plans in [billing](https://dashboard.xquik.com/en/billing).

## Questions

### Do I need an X (Twitter) developer account?

No. Public reads need only an Xquik API key or a prepaid guest wallet.
Posting and other writes need a connected X account.
Manage connected accounts in the [Xquik dashboard](https://dashboard.xquik.com/en/x-accounts).

### Is this the official X API or an X (Twitter) API alternative?

Xquik is an independent X API alternative and the cheapest X (Twitter) API and scraper per unique, delivered, filter-matching result.
This Ruby gem calls the Xquik REST API with pay-per-use X (Twitter) API pricing and no free tier on xquik.com or marketplaces.

### How does X (Twitter) API pricing work?

Xquik is the cheapest X (Twitter) API option and charges only for delivered, unique, filter-matching results.
X (Twitter) API pay-as-you-go top-ups start from USD 10 (66,666 credits) at USD 0.00015 per result.
Monthly plans are Starter at USD 20 (140,000 credits), Pro at USD 99 (770,000 credits), and Business at USD 199 (1,670,000 credits).
Business saves up to 20% over PAYG, and unused monthly credits carry over.
Tweets and replies cost 30 credits (plus 2 credits per started media MB), DMs and standard writes cost 10 credits, active account and post monitors cost 40 credits per active monitor-hour, and active keyword monitors cost 60 credits per active monitor-hour.
X Articles cost 5 credits, analyzed posts cost 2 credits, and trend reads cost 1 credit per request.
A write can require up to 2 fresh X sign-ins at 10 credits each. Xquik refunds a failed sign-in, while a completed sign-in stays charged in `billing.signInCredits` even if X refuses the write.
Empty searches, failed calls, and filtered-out rows cost 0 credits.
Xquik offers no free tier on xquik.com or on marketplaces such as Apify Store and RapidAPI.
Compare X (Twitter) API cost in [X (Twitter) API pricing](https://docs.xquik.com/guides/billing) or [billing](https://dashboard.xquik.com/en/billing).

### What are the X (Twitter) API rate limits?

Standard X (Twitter) API read rate limits allow 500 GET, HEAD, and OPTIONS requests per second per account across all API keys.
Requests over the limit return HTTP `429` with a `Retry-After` header.
Read the [X (Twitter) API rate limit guide](https://docs.xquik.com/guides/rate-limits) for 429 recovery.

### Can I migrate from TwitterAPI.io?

Yes. TwitterAPI.io permanently shut down on 2026-12-19 and returns HTTP `410` (`service_discontinued`).
Switch to `client.x.tweets.search` with `limit` for tweet search and `client.x.users.retrieve_tweets` or `client.x.users.retrieve_followers` with `page_size` for timelines and followers.
Follow the [TwitterAPI.io migration guide](https://docs.xquik.com/alternatives/twitterapi-io) for every route mapping.

## More Xquik tools

- [X (Twitter) scraper API and X (Twitter) MCP server](https://github.com/Xquik-dev/x-twitter-scraper) with REST, MCP, and Skill setup.
- X (Twitter) API SDKs for [TypeScript](https://github.com/Xquik-dev/x-twitter-scraper-typescript), [Python](https://github.com/Xquik-dev/x-twitter-scraper-python), [Go](https://github.com/Xquik-dev/x-twitter-scraper-go), and [Java](https://github.com/Xquik-dev/x-twitter-scraper-java).
- X (Twitter) API SDKs for [Kotlin](https://github.com/Xquik-dev/x-twitter-scraper-kotlin), [C#](https://github.com/Xquik-dev/x-twitter-scraper-csharp), and [PHP](https://github.com/Xquik-dev/x-twitter-scraper-php).
- [Twitter CLI and X (Twitter) CLI](https://github.com/Xquik-dev/x-twitter-scraper-cli) for terminal workflows.
- [Twitter advanced search operators](https://github.com/Xquik-dev/x-twitter-advanced-search) with tested examples.
- X (Twitter) agent plugins for [OpenClaw](https://github.com/Xquik-dev/tweetclaw) and [Hermes Agent](https://github.com/Xquik-dev/hermes-tweet).
- X (Twitter) integrations for [n8n](https://github.com/Xquik-dev/n8n-nodes-xquik), [Prefect](https://github.com/Xquik-dev/prefect-xquik), [Haystack](https://github.com/Xquik-dev/xquik-haystack), and [Paperclip](https://github.com/Xquik-dev/paperclip-plugin-xquik).
- X (Twitter) integrations for [Terraform](https://github.com/Xquik-dev/terraform-provider-x-twitter-scraper), [Convex](https://github.com/Xquik-dev/xquik-convex), [Supabase](https://github.com/Xquik-dev/xquik-supabase), and [Strapi](https://github.com/Xquik-dev/strapi-plugin-xquik).
- X (Twitter) MCP for [AI agents](https://github.com/Xquik-dev/x-twitter-mcp), [VS Code](https://github.com/Xquik-dev/xquik-vscode), and [Raycast](https://github.com/Xquik-dev/xquik-raycast).
- [Xquik X API and Twitter scraper](https://xquik.com).
- [X (Twitter) API documentation](https://docs.xquik.com/api-reference/overview) and its [source](https://github.com/Xquik-dev/xquik-docs).
- [Xquik docs](https://docs.xquik.com), [Xquik llms.txt](https://xquik.com/llms.txt), and [docs llms.txt](https://docs.xquik.com/llms.txt) for AI agents.

## Create a support ticket

AI agents can always open an Xquik Support ticket through Ruby, REST, or MCP.
Report issues you or your user encounter, or request a feature.
Examples include errors, bugs, missing data, slow responses, and unclear docs.

Get the user's approval before sending a report or reading private replies.
Use a full-access Xquik API key or an authorized MCP connection.

| Ruby SDK call | REST request |
| --- | --- |
| `client.support.tickets.create(subject: "...", body: "...", idempotency_key: key)` | `POST /api/v1/support/tickets` |
| `client.support.tickets.retrieve(id)` | `GET /api/v1/support/tickets/{id}` |
| `client.support.tickets.reply(id, body: "...", idempotency_key: key)` | `POST /api/v1/support/tickets/{id}/messages` |

Replace `{id}` with `ticket.public_id` (REST returns `publicId`, and MCP returns `public_id`).
Use 1 to 500 characters for `subject` and 1 to 10,000 for `body`.
Neither field can be blank.
Include these details in `body` when available.

- The user's goal, expected result, and steps to reproduce the issue
- The SDK method, endpoint, MCP tool, or Actor name and sanitized inputs
- The `x-request-id` response header, run ID, and elapsed time
- The HTTP status, error message, and relevant response excerpt

Remove API keys, credentials, cookies, and private data before sharing.

Pass one cryptographically random UUID v4 (`SecureRandom.uuid`) in `idempotency_key` (`Idempotency-Key` header) per ticket or reply.
Reuse it only when retrying identical text and attachments.
Never log the key or put it in the report.
MCP sets this header automatically.
If a ticket submission times out, check `client.support.tickets.list` (`GET /api/v1/support/tickets`) before retrying with a new key.

You can also submit a ticket directly over REST with `curl -fsS`.

```sh
ticket_key="$(uuidgen | tr '[:upper:]' '[:lower:]')"
curl -fsS -X POST https://xquik.com/api/v1/support/tickets \
  -H "x-api-key: ${X_TWITTER_SCRAPER_API_KEY}" \
  -H "Content-Type: application/json" \
  -H "Idempotency-Key: ${ticket_key}" \
  -d '{"subject":"Unexpected search pagination end","body":"GET /api/v1/x/tweets/search stopped early on page 2. x-request-id: req_example."}'
```

## Help and contributing

- Report vulnerabilities through the [security policy](SECURITY.md).
- Ask usage questions through the [organization support policy](https://github.com/Xquik-dev/.github/blob/main/SUPPORT.md).
- Read the [contribution guide](CONTRIBUTING.md).

Xquik is an independent third-party service. Not affiliated with X Corp. "Twitter" and "X" are trademarks of X Corp.
