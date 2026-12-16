# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "test_helper"

class XTwitterScraper::Test::PostContractWireTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
  end

  def teardown
    WebMock.reset!
    super
  end

  def client
    XTwitterScraper::Client.new(base_url: "http://localhost", api_key: "My API Key", max_retries: 0)
  end

  def test_top_posts_send_the_budget_in_a_header_and_keep_filters_in_the_query
    url = "http://localhost/x/tweets/top"
    page = {tweets: [], has_next_page: false, next_cursor: ""}
    stub_request(:get, url).with(query: {"fields" => "id,text", "pageSize" => "5"}).to_return_json(body: page)

    [0, 9000].each do |budget|
      client.x.tweets.list_top(page_budget_ms: budget, page_size: 5, fields: "id,text")
      assert_requested(
        :get,
        url,
        query: {"fields" => "id,text", "pageSize" => "5"},
        headers: {"X-Xquik-Page-Budget-Ms" => budget.to_s}
      )
    end
  end

  def test_top_posts_omit_the_header_without_a_budget
    stub_request(:get, "http://localhost/x/tweets/top")
      .with { |request| !request.headers.key?("X-Xquik-Page-Budget-Ms") }
      .to_return_json(body: {tweets: [], has_next_page: false, next_cursor: ""})

    assert_empty(client.x.tweets.list_top.tweets)
  end

  def test_an_event_names_the_post_and_its_author
    event = {
      id: "1",
      data: {},
      type: "post.edited",
      monitorId: "2",
      monitorType: "post",
      occurredAt: "2026-11-12T10:00:00Z",
      authorId: "3",
      authorUsername: "example",
      postId: "4",
      postUrl: "https://x.com/example/status/4"
    }
    stub_request(:get, "http://localhost/events/1").to_return_json(body: event)

    detail = client.events.retrieve("1")

    assert_equal("3", detail.author_id)
    assert_equal("example", detail.author_username)
    assert_equal("4", detail.post_id)
    assert_equal("https://x.com/example/status/4", detail.post_url)
  end

  def test_keyword_monitors_send_and_read_the_ten_keyword_events
    events = %w[
      tweet.new
      tweet.quote
      tweet.reply
      tweet.retweet
      tweet.media
      tweet.link
      tweet.poll
      tweet.mention
      tweet.hashtag
      tweet.longform
    ]
    assert_equal(events.sort, XTwitterScraper::KeywordEventType.values.map(&:to_s).sort)
    monitor = {
      id: "1",
      query: "ruby",
      eventTypes: events,
      isActive: true,
      createdAt: "2026-11-12T10:00:00Z",
      nextBillingAt: "2026-12-12T10:00:00Z"
    }
    stub_request(:post, "http://localhost/monitors/keywords")
      .with(body: {query: "ruby", eventTypes: events})
      .to_return_json(body: monitor)

    created = client.monitors.keywords.create(query: "ruby", event_types: events.map(&:to_sym))
    assert_equal(events.map(&:to_sym), created.event_types)
  end

  def test_structured_errors_keep_the_reason_and_next_step
    details = {
      type: "permission_error",
      message: "Permission required.",
      code: "x_account_connect_permission_required",
      reason: "missing_permission",
      next_step: "Use a key with permission to connect accounts."
    }
    error = XTwitterScraper::Internal::Type::Converter.coerce(
      XTwitterScraper::Error,
      {error: details, requiredPermission: "connectsXAccounts"}
    )

    assert_equal(:connectsXAccounts, error.required_permission)
    assert_equal(:x_account_connect_permission_required, error.error.code)
    assert_equal("missing_permission", error.error.reason)
    assert_equal(details[:next_step], error.error.next_step)
  end

  def test_query_errors_name_unknown_fields_and_suggest_replacements
    field = {
      code: "unknown_field",
      field: "author.nam",
      message: "Unknown field.",
      path: "query.fields",
      suggestion: "author.name"
    }
    error = XTwitterScraper::Internal::Type::Converter.coerce(
      XTwitterScraper::Error,
      {error: "unknown_field", allowedFields: ["author.name"], fieldErrors: [field]}
    )

    assert_equal(["author.name"], error.allowed_fields)
    assert_equal(:"query.fields", error.field_errors.first.path)
    assert_equal("author.name", error.field_errors.first.suggestion)
  end

  def test_legacy_errors_report_missing_parameters_and_skipped_posts
    error = XTwitterScraper::Error.new(
      error: :invalid_input,
      parameter: "source",
      required: %w[source target]
    )
    assert_equal("source", error.parameter)
    assert_equal(%w[source target], error.required)

    skipped = {entry: "x.com/nasa", reason: "This is a profile."}
    batch = XTwitterScraper::Internal::Type::Converter.coerce(
      XTwitterScraper::Error,
      {error: "invalid_tweet_id", skipped: [skipped]}
    )
    assert_equal("x.com/nasa", batch.skipped.first.entry)
    assert_equal("This is a profile.", batch.skipped.first.reason)
  end

  def test_both_error_formats_cover_the_same_codes
    legacy = XTwitterScraper::Error::Error::LegacyErrorCode.values
    structured = XTwitterScraper::Error::Error::StructuredError::Code.values

    assert_includes(legacy, :unsupported_cursor_parameter)
    assert_includes(legacy, :x_account_mismatch)
    assert_equal(legacy.sort, structured.sort)
  end
end
