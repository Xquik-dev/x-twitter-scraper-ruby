# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    module Monitors
      class KeywordCreateParams < XTwitterScraper::Internal::Type::BaseModel
        extend XTwitterScraper::Internal::Type::RequestParameters::Converter
        include XTwitterScraper::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Monitors::KeywordCreateParams,
              XTwitterScraper::Internal::AnyHash
            )
          end

        # Array of event types to subscribe to.
        sig { returns(T::Array[XTwitterScraper::KeywordEventType::OrSymbol]) }
        attr_accessor :event_types

        # X search query to monitor. Whitespace is normalized.
        sig { returns(String) }
        attr_accessor :query

        # Your own label for the keyword monitor. Its events carry it as monitorName.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig do
          params(
            event_types: T::Array[XTwitterScraper::KeywordEventType::OrSymbol],
            query: String,
            name: String,
            request_options: XTwitterScraper::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Array of event types to subscribe to.
          event_types:,
          # X search query to monitor. Whitespace is normalized.
          query:,
          # Your own label for the keyword monitor. Its events carry it as monitorName.
          name: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              event_types: T::Array[XTwitterScraper::KeywordEventType::OrSymbol],
              query: String,
              name: String,
              request_options: XTwitterScraper::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
