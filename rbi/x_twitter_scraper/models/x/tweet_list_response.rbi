# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    module X
      class TweetListResponse < XTwitterScraper::Models::PaginatedTweets
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::X::TweetListResponse,
              XTwitterScraper::Internal::AnyHash
            )
          end

        # Each `ids` entry that names no post, with why. Absent when every entry names a
        # post.
        sig do
          returns(
            T.nilable(
              T::Array[XTwitterScraper::Models::X::TweetListResponse::Skipped]
            )
          )
        end
        attr_reader :skipped

        sig do
          params(
            skipped:
              T::Array[
                XTwitterScraper::Models::X::TweetListResponse::Skipped::OrHash
              ]
          ).void
        end
        attr_writer :skipped

        # Requested post IDs that failed to load, in request order. They cost nothing.
        # Retry them. Absent when every post loaded.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :failed_ids

        sig { params(failed_ids: T::Array[String]).void }
        attr_writer :failed_ids

        # Requested post IDs skipped because your credits ran out, in request order. They
        # cost nothing. Retry them after adding credits. Absent when your credits covered
        # every post.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :unprocessed_ids

        sig { params(unprocessed_ids: T::Array[String]).void }
        attr_writer :unprocessed_ids

        # Requested tweets in request order.
        sig do
          params(
            skipped:
              T::Array[
                XTwitterScraper::Models::X::TweetListResponse::Skipped::OrHash
              ],
            failed_ids: T::Array[String],
            unprocessed_ids: T::Array[String]
          ).returns(T.attached_class)
        end
        def self.new(
          # Each `ids` entry that names no post, with why. Absent when every entry names a
          # post.
          skipped: nil,
          # Requested post IDs that failed to load, in request order. They cost nothing.
          # Retry them. Absent when every post loaded.
          failed_ids: nil,
          # Requested post IDs skipped because your credits ran out, in request order. They
          # cost nothing. Retry them after adding credits. Absent when your credits covered
          # every post.
          unprocessed_ids: nil
        )
        end

        sig do
          override.returns(
            {
              skipped:
                T::Array[
                  XTwitterScraper::Models::X::TweetListResponse::Skipped
                ],
              failed_ids: T::Array[String],
              unprocessed_ids: T::Array[String]
            }
          )
        end
        def to_hash
        end

        class Skipped < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::X::TweetListResponse::Skipped,
                XTwitterScraper::Internal::AnyHash
              )
            end

          # The entry as sent.
          sig { returns(String) }
          attr_accessor :entry

          # Why the entry names no post.
          sig { returns(String) }
          attr_accessor :reason

          sig do
            params(entry: String, reason: String).returns(T.attached_class)
          end
          def self.new(
            # The entry as sent.
            entry:,
            # Why the entry names no post.
            reason:
          )
          end

          sig { override.returns({ entry: String, reason: String }) }
          def to_hash
          end
        end
      end
    end
  end
end
