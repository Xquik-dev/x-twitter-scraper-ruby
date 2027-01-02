# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "test_helper"

class XTwitterScraperIdempotencyTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  UUID_V4 = /\A[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}\z/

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

  def test_generates_distinct_uuid4_keys_for_writes_and_omits_on_get
    seen_keys = []
    stub_request(:any, %r{\Ahttps://api\.example\.test/v1/}).to_return do |request|
      seen_keys << request.headers["Idempotency-Key"]
      {status: 200, body: "{}", headers: {"content-type" => "application/json"}}
    end

    client = XTwitterScraper::Client.new(base_url: "https://api.example.test/v1", api_key: "xq_test")
    client.request(method: :get, path: "x/users/NASA")
    client.request(method: :post, path: "draws", body: {tweetUrl: "https://x.com/a/status/1"})
    client.request(method: :patch, path: "monitors/42", body: {isActive: false})
    client.request(method: :put, path: "styles/1", body: {name: "v1"})
    client.request(method: :delete, path: "monitors/42")

    assert_nil(seen_keys[0])
    write_keys = seen_keys[1..]
    write_keys.each do |key|
      assert_match(UUID_V4, key.to_s)
    end
    assert_equal(4, write_keys.uniq.length)
  end

  def test_reuses_same_uuid4_idempotency_key_across_retries
    seen_keys = []
    committed = {}
    attempts = 0

    stub_request(:post, "https://api.example.test/v1/draws").to_return do |request|
      attempts += 1
      key = request.headers["Idempotency-Key"]
      seen_keys << key
      if attempts == 1
        committed[key] = {"id" => "draw_#{committed.length + 1}"}
        {
          status: 503,
          body: '{"error":"service_unavailable"}',
          headers: {"content-type" => "application/json"}
        }
      else
        result = committed[key] ||= {"id" => "draw_#{committed.length + 1}"}
        {status: 200, body: JSON.generate(result), headers: {"content-type" => "application/json"}}
      end
    end

    client = XTwitterScraper::Client.new(
      base_url: "https://api.example.test/v1",
      api_key: "xq_test",
      max_retries: 2
    )
    response = client.request(method: :post, path: "draws", body: {tweetUrl: "https://x.com/a/status/1"})

    assert_equal({id: "draw_1"}, response)
    assert_equal(2, seen_keys.length)
    assert_equal(1, seen_keys.uniq.length)
    assert_match(UUID_V4, seen_keys[0])
    assert_equal(1, committed.length)
  end

  def test_preserves_caller_idempotency_key_and_stops_on_conflict
    seen_keys = []
    conflict_attempts = 0

    stub_request(:post, "https://api.example.test/v1/draws").to_return do |request|
      seen_keys << request.headers["Idempotency-Key"]
      {status: 200, body: "{}", headers: {"content-type" => "application/json"}}
    end
    stub_request(:post, "https://api.example.test/v1/conflict").to_return do
      conflict_attempts += 1
      {
        status: 409,
        body: '{"error":"idempotency_conflict"}',
        headers: {"content-type" => "application/json", "x-should-retry" => "false"}
      }
    end

    client = XTwitterScraper::Client.new(
      base_url: "https://api.example.test/v1",
      api_key: "xq_test",
      max_retries: 2
    )
    client.request(
      method: :post,
      path: "draws",
      body: {},
      request_options: {extra_headers: {"Idempotency-Key" => "caller-header-key"}}
    )
    client.request(
      method: :post,
      path: "draws",
      body: {},
      request_options: {idempotency_key: "caller-option-key"}
    )
    assert_raises(XTwitterScraper::Errors::ConflictError) do
      client.request(method: :post, path: "conflict", body: {})
    end

    assert_equal(%w[caller-header-key caller-option-key], seen_keys)
    assert_equal(1, conflict_attempts)
  end
end
