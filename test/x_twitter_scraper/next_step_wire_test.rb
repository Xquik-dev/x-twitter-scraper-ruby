# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "test_helper"

class XTwitterScraper::Test::NextStepWireTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  STEP = "Send the same request again with cursor set to next_cursor to get the next page."
  CURSOR = "DAACCgACGRElMJcAAA"
  PAGE_TYPES = [
    XTwitterScraper::Models::PaginatedTweets,
    XTwitterScraper::Models::PaginatedUsers,
    XTwitterScraper::Models::PaginatedUserIds,
    XTwitterScraper::Models::PaginatedLists,
    XTwitterScraper::Models::PaginatedCommunityNotes,
    XTwitterScraper::Models::PaginatedJobs,
    XTwitterScraper::Models::CommunityPage,
    XTwitterScraper::Models::TweetAnalysisPage,
    XTwitterScraper::Models::SportsGamePosts,
    XTwitterScraper::Models::XGetNotificationsResponse,
    XTwitterScraper::Models::XGetTrendsHistoryResponse,
    XTwitterScraper::Models::TopicFilteredTweets,
    XTwitterScraper::Models::ImageFilteredTweets,
    XTwitterScraper::Models::UserListPage,
    XTwitterScraper::Models::X::SpaceSearchResponse,
    XTwitterScraper::Models::X::DmRetrieveHistoryResponse,
    XTwitterScraper::Models::X::BookmarkRetrieveFoldersResponse,
    XTwitterScraper::Models::X::TweetListResponse,
    XTwitterScraper::Models::X::TweetGetRepliesResponse,
    XTwitterScraper::Models::X::TweetSearchResponse::TweetSearchCoverageResponse,
    XTwitterScraper::Models::X::UserRetrieveFollowersResponse::UserListCoverageResponse,
    XTwitterScraper::Models::X::UserRetrieveFollowingResponse::UserListCoverageResponse,
    XTwitterScraper::Models::X::UserRetrieveVerifiedFollowersResponse::UserListCoverageResponse,
    XTwitterScraper::Models::X::ListRetrieveFollowersResponse::UserListCoverageResponse,
    XTwitterScraper::Models::X::ListRetrieveMembersResponse::UserListCoverageResponse
  ].freeze
  NEW_CODES = [:invalid_language, :invalid_league, :invalid_game_id, :unsupported_league, :game_not_found].freeze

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

  def test_each_page_with_more_reads_its_next_step
    PAGE_TYPES.each do |type|
      page = type.new(has_next_page: true, next_cursor: CURSOR, next_step: STEP)

      assert_equal(STEP, page.next_step, type.name)
      assert_equal(STEP, page.to_h[:next_step], type.name)
    end
  end

  def test_each_last_page_has_no_next_step
    PAGE_TYPES.each do |type|
      assert_nil(type.new(has_next_page: false, next_cursor: "").next_step, type.name)
    end
  end

  def test_a_quotes_page_with_more_reads_its_next_step_from_the_wire
    stub_request(:get, "http://localhost/x/tweets/1/quotes").to_return_json(
      body: {tweets: [], has_next_page: true, next_cursor: CURSOR, next_step: STEP}
    )

    assert_equal(STEP, client.x.tweets.get_quotes("1").next_step)
  end

  def test_a_last_quotes_page_reads_no_next_step_from_the_wire
    stub_request(:get, "http://localhost/x/tweets/1/quotes").to_return_json(
      body: {tweets: [], has_next_page: false, next_cursor: ""}
    )

    assert_nil(client.x.tweets.get_quotes("1").next_step)
  end

  def test_an_error_reads_its_next_step
    error = XTwitterScraper::Models::Error.new(error: "invalid_league", next_step: "Send a league the API lists.")

    assert_equal("Send a league the API lists.", error.next_step)
    assert_nil(XTwitterScraper::Models::Error.new(error: "internal_error").next_step)
  end

  def test_both_error_code_lists_know_the_new_codes
    assert_empty(NEW_CODES - XTwitterScraper::Models::Error::Error::LegacyErrorCode.values)
    assert_empty(NEW_CODES - XTwitterScraper::Models::Error::Error::StructuredError::Code.values)
  end
end
