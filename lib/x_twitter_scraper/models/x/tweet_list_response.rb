# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    module X
      # @see XTwitterScraper::Resources::X::Tweets#list
      class TweetListResponse < XTwitterScraper::Models::PaginatedTweets
        # @!attribute skipped
        #   Each `ids` entry that names no post, with why. Absent when every entry names a
        #   post.
        #
        #   @return [Array<XTwitterScraper::Models::X::TweetListResponse::Skipped>, nil]
        optional :skipped, -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::X::TweetListResponse::Skipped] }

        # @!attribute failed_ids
        #   Requested post IDs that failed to load, in request order. They cost nothing.
        #   Retry them. Absent when every post loaded.
        #
        #   @return [Array<String>, nil]
        optional :failed_ids, XTwitterScraper::Internal::Type::ArrayOf[String]

        # @!attribute unprocessed_ids
        #   Requested post IDs skipped because your credits ran out, in request order. They
        #   cost nothing. Retry them after adding credits. Absent when your credits covered
        #   every post.
        #
        #   @return [Array<String>, nil]
        optional :unprocessed_ids, XTwitterScraper::Internal::Type::ArrayOf[String]

        # @!method initialize(skipped: nil, failed_ids: nil, unprocessed_ids: nil)
        #   Requested tweets in request order.
        #
        #   @param skipped [Array<XTwitterScraper::Models::X::TweetListResponse::Skipped>] Each `ids` entry that names no post, with why. Absent when every entry names a
        #
        #   @param failed_ids [Array<String>] Requested post IDs that failed to load, in request order. They cost nothing. Retry them. Absent when every post loaded.
        #
        #   @param unprocessed_ids [Array<String>] Requested post IDs skipped because your credits ran out, in request order. They cost nothing. Retry them after adding credits. Absent when your credits covered every post.

        class Skipped < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute entry
          #   The entry as sent.
          #
          #   @return [String]
          required :entry, String

          # @!attribute reason
          #   Why the entry names no post.
          #
          #   @return [String]
          required :reason, String

          # @!method initialize(entry:, reason:)
          #   @param entry [String] The entry as sent.
          #
          #   @param reason [String] Why the entry names no post.
        end
      end
    end
  end
end
