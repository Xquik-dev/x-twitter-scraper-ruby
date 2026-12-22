# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    # @see XTwitterScraper::Resources::Webhooks#replay
    class WebhookReplayParams < XTwitterScraper::Internal::Type::BaseModel
      extend XTwitterScraper::Internal::Type::RequestParameters::Converter
      include XTwitterScraper::Internal::Type::RequestParameters

      # @!attribute id
      #   Resource ID returned by the matching create or list endpoint.
      #
      #   @return [String]
      required :id, String

      # @!attribute from
      #
      #   @return [String, Time]
      required :from, union: -> { XTwitterScraper::Models::WebhookReplayParams::From }

      # @!attribute to
      #
      #   @return [String, Time]
      required :to, union: -> { XTwitterScraper::Models::WebhookReplayParams::To }

      # @!attribute status
      #
      #   @return [Symbol, XTwitterScraper::Models::WebhookReplayParams::Status]
      required :status, enum: -> { XTwitterScraper::Models::WebhookReplayParams::Status }

      # @!attribute event_types
      #   Event types to deliver, from account, keyword & post monitors.
      #
      #   @return [Array<Symbol, XTwitterScraper::Models::StreamEventType>, nil]
      optional :event_types, -> { XTwitterScraper::Internal::Type::ArrayOf[enum: XTwitterScraper::Models::StreamEventType] }, api_name: :eventTypes

      # @!method initialize(id:, from:, to:, status:, event_types: nil, request_options: {})
      #   @param id [String] Resource ID returned by the matching create or list endpoint.
      #
      #   @param from [String, Time]
      #
      #   @param to [String, Time]
      #
      #   @param status [Symbol, XTwitterScraper::Models::WebhookReplayParams::Status]
      #
      #   @param event_types [Array<Symbol, XTwitterScraper::Models::StreamEventType>] Event types to deliver, from account, keyword & post monitors.
      #
      #   @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}]

      module From
        extend XTwitterScraper::Internal::Type::Union

        variant String

        variant Time

        # @!method self.variants
        #   @return [Array(String, Time)]
      end

      module To
        extend XTwitterScraper::Internal::Type::Union

        variant String

        variant Time

        # @!method self.variants
        #   @return [Array(String, Time)]
      end

      module Status
        extend XTwitterScraper::Internal::Type::Enum

        EXHAUSTED = :exhausted
        DELIVERED = :delivered
        ALL = :all

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
