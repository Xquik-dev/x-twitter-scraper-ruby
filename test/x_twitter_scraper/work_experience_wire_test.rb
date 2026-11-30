# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "test_helper"

class XTwitterScraper::Test::WorkExperienceWireTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  PAST_ROLE = {
    id: "1453",
    title: "Staff Engineer",
    companyName: "Example Org",
    employmentType: "FullTime",
    location: "Toronto",
    description: "Led the search team.",
    startMonth: 3,
    startYear: 2019,
    endMonth: 11,
    endYear: 2024,
    companyImage: {mediaId: "1880000000000000000", url: "https://pbs.twimg.com/media/company.jpg"},
    companyUser: {
      id: "9876543210",
      username: "exampleorg",
      name: "Example Org",
      profilePicture: "https://pbs.twimg.com/profile_images/1/logo_normal.jpg",
      profilePictureOriginal: "https://pbs.twimg.com/profile_images/1/logo.jpg",
      verifiedType: "Business"
    }
  }.freeze

  CURRENT_ROLE = {id: "1454", title: "Founder", companyName: "New Co", startMonth: 1, startYear: 2025}.freeze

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

  def test_a_profile_reads_each_role_in_its_work_history
    stub_request(:get, "http://localhost/x/users/someone").to_return_json(
      body: {id: "1", username: "someone", name: "Someone", workExperience: [PAST_ROLE, CURRENT_ROLE]}
    )

    past, current = client.x.users.retrieve("someone").work_experience

    assert_equal(
      ["1453", "Staff Engineer", "Example Org", "FullTime", "Toronto", "Led the search team.", 3, 2019, 11, 2024],
      [
        past.id,
        past.title,
        past.company_name,
        past.employment_type,
        past.location,
        past.description,
        past.start_month,
        past.start_year,
        past.end_month,
        past.end_year
      ]
    )
    assert_equal(
      ["1880000000000000000", "https://pbs.twimg.com/media/company.jpg"],
      [past.company_image.media_id, past.company_image.url]
    )
    assert_equal(
      [
        "9876543210",
        "exampleorg",
        "Example Org",
        "https://pbs.twimg.com/profile_images/1/logo_normal.jpg",
        "https://pbs.twimg.com/profile_images/1/logo.jpg",
        "Business"
      ],
      [
        past.company_user.id,
        past.company_user.username,
        past.company_user.name,
        past.company_user.profile_picture,
        past.company_user.profile_picture_original,
        past.company_user.verified_type
      ]
    )
    assert_equal(["Founder", 1, 2025, nil, nil], [current.title, current.start_month, current.start_year, current.end_month, current.end_year])
  end

  def test_a_profile_without_work_history_reads_none
    stub_request(:get, "http://localhost/x/users/someone").to_return_json(
      body: {id: "1", username: "someone", name: "Someone"}
    )

    assert_nil(client.x.users.retrieve("someone").work_experience)
  end

  def test_a_community_creator_reads_its_work_history
    stub_request(:get, "http://localhost/x/communities/find").with(query: {"q" => "rust"}).to_return_json(
      body: {
        communities: [
          {
            id: "99",
            name: "Rust",
            memberCount: 10,
            isNsfw: false,
            creator: {id: "1", username: "someone", verified: true, workExperience: [CURRENT_ROLE]}
          }
        ],
        has_next_page: false,
        next_cursor: ""
      }
    )

    role = client.x.communities.find(q: "rust").communities.first.creator.work_experience.first

    assert_equal(["1454", "Founder", "New Co"], [role.id, role.title, role.company_name])
  end
end
