# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    module Monitors
      # @see XTwitterScraper::Resources::Monitors::Keywords#create
      class KeywordCreateParams < XTwitterScraper::Internal::Type::BaseModel
        extend XTwitterScraper::Internal::Type::RequestParameters::Converter
        include XTwitterScraper::Internal::Type::RequestParameters

        # @!attribute event_types
        #   Array of event types to subscribe to.
        #
        #   @return [Array<Symbol, XTwitterScraper::Models::KeywordEventType>]
        required :event_types,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[enum: XTwitterScraper::KeywordEventType] },
                 api_name: :eventTypes

        # @!attribute query
        #   X search query to monitor. Whitespace is normalized.
        #
        #   @return [String]
        required :query, String

        # @!attribute name
        #   Your own label for the keyword monitor. Its events carry it as monitorName.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(event_types:, query:, name: nil, request_options: {})
        #   @param event_types [Array<Symbol, XTwitterScraper::Models::KeywordEventType>] Array of event types to subscribe to.
        #
        #   @param query [String] X search query to monitor. Whitespace is normalized.
        #
        #   @param name [String] Your own label for the keyword monitor. Its events carry it as monitorName.
        #
        #   @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
