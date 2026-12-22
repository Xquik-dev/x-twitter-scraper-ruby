# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "test_helper"

class XTwitterScraper::Test::APIFields20261222WireTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  FACEPILE = [
    {
      id: "1",
      username: "nasa",
      profilePicture: "https://pbs.twimg.com/1_normal.jpg",
      profilePictureOriginal: "https://pbs.twimg.com/1.jpg"
    },
    {id: "2", profilePicture: "https://pbs.twimg.com/2_normal.jpg"},
    {id: "3", username: "esa", name: "ESA"}
  ].freeze
  REPLAY = "http://localhost/webhooks/7/replay"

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

  def community = {id: "99", name: "Example", member_count: 3, is_nsfw: false, membersFacepile: FACEPILE}

  def assert_facepile(members, preview)
    assert_equal([preview, preview, XTwitterScraper::Models::UserProfile], members.map(&:class))
    assert_equal(["nasa", nil, "esa"], members.map(&:username))
    assert_equal(
      ["https://pbs.twimg.com/1.jpg", nil, nil],
      members.map(&:profile_picture_original)
    )
  end

  def test_community_details_read_each_member_preview_with_and_without_a_username
    stub_request(:get, "http://localhost/x/communities/99/info").to_return_json(body: {community: community})

    assert_facepile(
      client.x.communities.retrieve_info("99").community.members_facepile,
      XTwitterScraper::Models::X::CommunityRetrieveInfoResponse::Community::MembersFacepile::CommunityMemberPreview
    )
  end

  def test_a_community_search_reads_each_member_preview_with_and_without_a_username
    stub_request(:get, "http://localhost/x/communities/find").with(query: {"q" => "space"}).to_return_json(
      body: {communities: [community], has_next_page: false, next_cursor: ""}
    )

    assert_facepile(
      client.x.communities.find(q: "space").communities.first.members_facepile,
      XTwitterScraper::Models::CommunityMemberPreview
    )
  end

  def test_a_built_member_preview_keeps_its_username
    preview = XTwitterScraper::Models::CommunityMemberPreview.new(id: "1", username: "nasa")

    assert_equal({id: "1", username: "nasa"}, preview.to_h)
    assert_nil(XTwitterScraper::Models::CommunityMemberPreview.new(id: "2").username)
  end

  def test_a_tweet_batch_names_the_posts_that_failed_and_the_posts_credits_did_not_cover
    stub_request(:get, "http://localhost/x/tweets").with(query: {"ids" => "1,2,3"}).to_return_json(
      body: {tweets: [], has_next_page: false, next_cursor: "", failed_ids: ["2"], unprocessed_ids: ["3"]}
    )

    page = client.x.tweets.list(ids: "1,2,3")

    assert_instance_of(XTwitterScraper::Models::X::TweetListResponse, page)
    assert_equal([["2"], ["3"]], [page.failed_ids, page.unprocessed_ids])
  end

  def test_a_complete_tweet_batch_names_no_failed_or_unprocessed_posts
    stub_request(:get, "http://localhost/x/tweets").with(query: {"ids" => "1"}).to_return_json(
      body: {tweets: [], has_next_page: false, next_cursor: ""}
    )

    page = client.x.tweets.list(ids: "1")

    assert_equal([nil, nil], [page.failed_ids, page.unprocessed_ids])
  end

  def test_replay_sends_its_window_status_and_event_types
    replay = stub_request(:post, REPLAY).with(
      body: {
        "from" => "2026-12-10T09:00:00Z",
        "to" => "2026-12-10T10:00:00Z",
        "status" => "exhausted",
        "eventTypes" => ["tweet.new", "post.reply.new"]
      }
    ).to_return_json(body: {queued: 3})

    response = client.webhooks.replay(
      "7",
      from: Time.utc(2026, 12, 10, 9),
      to: "2026-12-10T10:00:00Z",
      status: :exhausted,
      event_types: [:"tweet.new", :"post.reply.new"]
    )

    assert_requested(replay)
    assert_instance_of(XTwitterScraper::Models::WebhookReplayResponse, response)
    assert_equal(3, response.queued)
  end

  def test_replay_leaves_out_event_types_when_none_are_named
    replay = stub_request(:post, REPLAY).with(
      body: {"from" => "2026-12-10T09:00:00Z", "to" => "2026-12-10T10:00:00Z", "status" => "all"}
    ).to_return_json(body: {queued: 0})

    response = client.webhooks.replay(
      "7",
      from: "2026-12-10T09:00:00Z",
      to: "2026-12-10T10:00:00Z",
      status: XTwitterScraper::WebhookReplayParams::Status::ALL
    )

    assert_requested(replay)
    assert_equal(0, response.queued)
  end
end
