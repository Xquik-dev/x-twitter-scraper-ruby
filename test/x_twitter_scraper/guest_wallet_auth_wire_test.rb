# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "test_helper"

class XTwitterScraper::Test::GuestWalletAuthWireTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  WALLET = "http://localhost/guest-wallets"

  def before_all
    super
    WebMock.enable!
  end

  def teardown
    WebMock.reset!
    super
  end

  def client(api_key: "My API Key", bearer_token: nil)
    XTwitterScraper::Client.new(
      base_url: "http://localhost",
      api_key: api_key,
      bearer_token: bearer_token,
      max_retries: 0
    )
  end

  def stub_wallet(verb, path, model, credentials)
    stub_request(verb, "#{WALLET}#{path}").with do |request|
      request.headers.values_at("Authorization", "X-Api-Key") == credentials
    end.to_return_json(body: XTwitterScraper::Test::MockPayload.example(model))
  end

  def test_a_guest_key_authenticates_wallet_calls_as_a_bearer_token
    credentials = ["Bearer guest-key", nil]
    status = stub_wallet(:get, "/status", XTwitterScraper::Models::GuestWalletRetrieveStatusResponse, credentials)
    topup = stub_wallet(:post, "/topups", XTwitterScraper::Models::GuestWalletTopupResponse, credentials)
    guest = client(api_key: nil, bearer_token: "guest-key")

    guest.guest_wallets.retrieve_status
    guest.guest_wallets.topup(amount_minor: 1000, idempotency_key: "e1cb97d8-ddf3-4aaa-ad0a-49e4a0d1cfaa")

    assert_requested(status)
    assert_requested(topup)
  end

  def test_a_guest_key_still_authenticates_wallet_calls_as_an_api_key
    credentials = [nil, "guest-key"]
    status = stub_wallet(:get, "/status", XTwitterScraper::Models::GuestWalletRetrieveStatusResponse, credentials)
    topup = stub_wallet(:post, "/topups", XTwitterScraper::Models::GuestWalletTopupResponse, credentials)
    guest = client(api_key: "guest-key")

    guest.guest_wallets.retrieve_status
    guest.guest_wallets.topup(amount_minor: 1000, idempotency_key: "e1cb97d8-ddf3-4aaa-ad0a-49e4a0d1cfaa")

    assert_requested(status)
    assert_requested(topup)
  end

  def test_wallet_creation_sends_no_credentials
    creation = stub_wallet(:post, "", XTwitterScraper::Models::GuestWalletCreateResponse, [nil, nil])

    client(bearer_token: "My Bearer Token").guest_wallets.create(
      amount_minor: 1000,
      idempotency_key: "e1cb97d8-ddf3-4aaa-ad0a-49e4a0d1cfaa"
    )

    assert_requested(creation)
  end
end
