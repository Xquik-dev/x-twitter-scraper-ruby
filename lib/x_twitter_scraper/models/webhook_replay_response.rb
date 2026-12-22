# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    # @see XTwitterScraper::Resources::Webhooks#replay
    class WebhookReplayResponse < XTwitterScraper::Internal::Type::BaseModel
      # @!attribute queued
      #
      #   @return [Integer]
      required :queued, Integer

      # @!method initialize(queued:)
      #   @param queued [Integer]
    end
  end
end
