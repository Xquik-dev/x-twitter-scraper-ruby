# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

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
