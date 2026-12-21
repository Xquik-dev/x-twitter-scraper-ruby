# Twitter Ruby SDK, X (Twitter) API Gem & Twitter Scraper by Xquik

[![Framer builds a tweet ticker with Xquik](https://img.youtube.com/vi/4UOSpoOoC3Y/maxresdefault.jpg)](https://youtu.be/4UOSpoOoC3Y?t=367)

[Watch Framer build a tweet ticker with Xquik from 6:07](https://youtu.be/4UOSpoOoC3Y?t=367).
This Ruby Twitter gem calls the Xquik X (Twitter) REST API.
It is a typed Ruby client for the Xquik X (Twitter) data API.

Search tweets with this Twitter Ruby SDK, a Twitter scraper & tweet scraper.
Run Twitter search, scrape tweets & export Twitter followers.
Monitor X (Twitter) account updates & manage Twitter webhooks.
Pay-as-you-go reads cost $0.00015 per result.
Public reads need no X (Twitter) developer account or connected X account.

Xquik is the world's fastest and cheapest X (Twitter) scraper service with the most complete X (Twitter) data.
Most other Apify Actors charge before filtering or deduplication.
Xquik charges only for delivered, unique, filter-matching results and never pads rows.
Xquik is independent and not affiliated with X Corp.

<!-- trust:win:start -->

The Xquik REST API read 45 tweets per second on 2026-10-15. That cost $0.15 per 1,000. The fastest of 4 rival Actors read 12.5 per second. The cheapest cost $0.173 per 1,000. [Compare each run](https://xquik.com/en/benchmarks#benchmark-x-tweet-scraper). Most rival Actors charge before they filter or drop repeats. Xquik charges only for delivered, unique, filter-matching results.

<!-- trust:win:end -->

## Install the X (Twitter) API Ruby gem

The SDK requires Ruby 3.2.0 or later.

Add the gem to your `Gemfile`.

```ruby
gem "x-twitter-scraper", "~> 0.12.0"
```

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

Next, read the [Ruby SDK guide](https://docs.xquik.com/sdks/ruby), [REST API reference](https://docs.xquik.com/api-reference/overview), [MCP guide](https://docs.xquik.com/mcp/overview) or [RubyGems page](https://rubygems.org/gems/x-twitter-scraper).

## Guest wallet & MPP accountless access

Prepaid [Guest Wallets](https://docs.xquik.com/guides/guest-wallets) start at $10 with no signup.
Eligible public reads cost $0.00015 per result through the Bearer flow.
Pass the key through `bearer_token`, then check wallet status or top up.

```ruby
guest_client = XTwitterScraper::Client.new(
  bearer_token: ENV["X_TWITTER_SCRAPER_BEARER_TOKEN"]
)

wallet = guest_client.guest_wallets.retrieve_status
```

Keep guest keys out of source code, URLs, and logs.
For per-call HTTP 402 reads with Tempo USDC, follow the [MPP quickstart](https://docs.xquik.com/mpp/quickstart).
Use this Ruby REST SDK in application code, and add `https://xquik.com/mcp` to MCP clients per the [MCP guide](https://docs.xquik.com/mcp/overview).

<!-- trust:start -->

## Benchmarks & usage

[![x-twitter-scraper downloads on RubyGems](https://img.shields.io/endpoint?url=https%3A%2F%2Fxquik.com%2Fbadges%2Frubygems-x-twitter-scraper.json)](https://rubygems.org/gems/x-twitter-scraper)
[![X (Twitter) API p99 server read time](https://img.shields.io/endpoint?url=https%3A%2F%2Fxquik.com%2Fbadges%2Frest-p99.json)](https://xquik.com/en/benchmarks#speed)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/13739/badge)](https://www.bestpractices.dev/projects/13739)

- 12,000+ downloads of x-twitter-scraper on RubyGems ([source](https://rubygems.org/gems/x-twitter-scraper)) <!-- trust:rubygems-x-twitter-scraper 12400 -->
- 24.2 s p99 REST server read time over 7 days, failures included ([source](https://xquik.com/en/benchmarks#speed)) <!-- trust:rest-p99 24197 -->
- This repo meets the OpenSSF Best Practices passing criteria ([source](https://www.bestpractices.dev/projects/13739)) <!-- trust:openssf-x-twitter-scraper-ruby 1 -->

Checked on 2026-12-21. See each number with its date & source on [xquik.com/en/benchmarks](https://xquik.com/en/benchmarks) or as [JSON](https://xquik.com/trust.json).

<!-- trust:end -->

## Scrape Twitter, export Twitter followers & monitor accounts

| Task | REST route | Usage |
| --- | --- | --- |
| Search tweets without the X API | `GET /x/tweets/search` | Use keyword or advanced operator queries. |
| Read an X (Twitter) profile timeline | `GET /x/users/{id}/tweets` | Paginate bounded results. |
| Scrape Twitter followers | `GET /x/users/{id}/followers` | Use an extraction for complete datasets. |
| Scrape following accounts | `GET /x/users/{id}/following` | Use an extraction for complete datasets. |
| Read a home timeline | `GET /x/timeline` | Connect an X account first. |
| Export large X (Twitter) datasets | `POST /extractions` | Poll status, then download results. |
| Download or upload media | `/x/media/*` | Use typed file helpers. |
| Monitor an account | `POST /monitors` | Deliver signed HMAC X (Twitter) webhook events. |
| Post a tweet or reply | `POST /x/tweets` | Confirm the account and payload. |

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

The SDK retries connection errors, timeouts & HTTP 408, 409, 429, and 5xx responses.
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

## Concurrency & connection pooling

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

## Questions

### Do I need an X (Twitter) developer account?

No. Public reads need only an Xquik API key and no connected X account.
Writes and private reads need a connected X (Twitter) account.
Private reads include bookmarks, notifications, home timeline & DM history.
Manage connected accounts in the [Xquik dashboard](https://dashboard.xquik.com/en/x-accounts).

### Is this the official X API or a Twitter API alternative?

Xquik is an independent X API alternative and cheap Twitter API.
This Ruby gem calls the Xquik REST API with pay-per-use Twitter API pricing.

### How does X (Twitter) API pricing work?

Xquik charges only for delivered, unique, filter-matching results.
Monthly plans start from $20, with up to 20% volume discounts.
X (Twitter) API pay-as-you-go top-ups start from a $10 minimum.
Most reads cost 1 credit, or $0.00015 on top-ups.
Articles cost 5 credits, and analyzed posts cost 2 credits.
Active monitors cost 30 credits per active monitor-hour.
X sign-in costs 10 credits.
Compare X (Twitter) API cost in [X (Twitter) API pricing](https://docs.xquik.com/guides/billing) or [billing](https://dashboard.xquik.com/en/billing).

### What are the X (Twitter) API rate limits?

Xquik enforces 3 standard X (Twitter) API rate limit windows per user.
Reads allow 500 requests per second.
Xquik changes allow 6,000 requests per 60 seconds.
Connected X (Twitter) actions allow 120 requests per 60 seconds.
Read the [X (Twitter) API rate limit guide](https://docs.xquik.com/guides/rate-limits) for 429 recovery.

## More Xquik tools

- [X (Twitter) scraper API & X (Twitter) MCP server](https://github.com/Xquik-dev/x-twitter-scraper) with REST, MCP & Skill setup.
- X (Twitter) API SDKs for [TypeScript](https://github.com/Xquik-dev/x-twitter-scraper-typescript), [Python](https://github.com/Xquik-dev/x-twitter-scraper-python), [Go](https://github.com/Xquik-dev/x-twitter-scraper-go) & [Java](https://github.com/Xquik-dev/x-twitter-scraper-java).
- X (Twitter) API SDKs for [Kotlin](https://github.com/Xquik-dev/x-twitter-scraper-kotlin), [C#](https://github.com/Xquik-dev/x-twitter-scraper-csharp) & [PHP](https://github.com/Xquik-dev/x-twitter-scraper-php).
- [Twitter CLI & X (Twitter) CLI](https://github.com/Xquik-dev/x-twitter-scraper-cli) for terminal workflows.
- [Twitter advanced search operators](https://github.com/Xquik-dev/x-twitter-advanced-search) with tested examples.
- X (Twitter) agent plugins for [OpenClaw](https://github.com/Xquik-dev/tweetclaw) & [Hermes Agent](https://github.com/Xquik-dev/hermes-tweet).
- X (Twitter) integrations for [n8n](https://github.com/Xquik-dev/n8n-nodes-xquik), [Prefect](https://github.com/Xquik-dev/prefect-xquik), [Haystack](https://github.com/Xquik-dev/xquik-haystack) & [Paperclip](https://github.com/Xquik-dev/paperclip-plugin-xquik).
- X (Twitter) integrations for [Terraform](https://github.com/Xquik-dev/terraform-provider-x-twitter-scraper), [Convex](https://github.com/Xquik-dev/xquik-convex), [Supabase](https://github.com/Xquik-dev/xquik-supabase) & [Strapi](https://github.com/Xquik-dev/strapi-plugin-xquik).
- X (Twitter) MCP for [AI agents](https://github.com/Xquik-dev/xquik-mcp), [VS Code](https://github.com/Xquik-dev/xquik-vscode) & [Raycast](https://github.com/Xquik-dev/xquik-raycast).
- [Xquik X API & Twitter scraper](https://xquik.com).
- [X (Twitter) API documentation](https://docs.xquik.com/api-reference/overview) and its [source](https://github.com/Xquik-dev/xquik-docs).
- [Xquik docs](https://docs.xquik.com), [Xquik llms.txt](https://xquik.com/llms.txt) & [docs llms.txt](https://docs.xquik.com/llms.txt) for AI agents.

## Help & contributing

- Report vulnerabilities through the [security policy](SECURITY.md).
- Ask usage questions through the [organization support policy](https://github.com/Xquik-dev/.github/blob/main/SUPPORT.md).
- Read the [contribution guide](CONTRIBUTING.md).

Xquik is an independent third-party service. Not affiliated with X Corp. "Twitter" and "X" are trademarks of X Corp.
