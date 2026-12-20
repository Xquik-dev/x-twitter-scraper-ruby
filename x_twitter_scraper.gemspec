# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "lib/x_twitter_scraper/version"

Gem::Specification.new do |s|
  s.name = "x-twitter-scraper"
  s.version = XTwitterScraper::VERSION
  s.summary = "X (Twitter) API Ruby gem & Twitter scraper. Scrape tweets, read profiles, " \
              "export followers & manage Twitter webhooks. Not affiliated with X Corp."
  s.description = "X (Twitter) API Ruby gem & Twitter scraper by Xquik. " \
                  "Scrape tweets, read timelines, export followers & manage Twitter webhooks with typed Ruby models. " \
                  "Xquik is the world's fastest and cheapest X (Twitter) scraper service. " \
                  "It returns the most complete X (Twitter) data. " \
                  "Not affiliated with X Corp."
  s.authors = ["Xquik"]
  s.email = "support@xquik.com"
  s.license = "Apache-2.0"
  s.homepage = "https://docs.xquik.com/sdks/ruby"
  s.metadata["homepage_uri"] = s.homepage
  s.metadata["source_code_uri"] = "https://github.com/Xquik-dev/x-twitter-scraper-ruby"
  s.metadata["documentation_uri"] = "https://docs.xquik.com/api-reference/overview"
  s.metadata["changelog_uri"] = "https://github.com/Xquik-dev/x-twitter-scraper-ruby/blob/main/CHANGELOG.md"
  s.metadata["bug_tracker_uri"] = "https://github.com/Xquik-dev/x-twitter-scraper-ruby/issues"
  s.metadata["rubygems_mfa_required"] = false.to_s
  s.required_ruby_version = ">= 3.2.0"

  s.files = Dir[
    "lib/**/*.rb",
    "rbi/**/*.rbi",
    "sig/**/*.rbs",
    "manifest.yaml",
    "LICENSE",
    "SECURITY.md",
    "CHANGELOG.md",
    ".ignore"
  ]
  s.extra_rdoc_files = ["README.md"]
  s.add_dependency "base64"
  s.add_dependency "cgi"
  s.add_dependency "connection_pool"
end
