# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    class WebhookReplayResponse < XTwitterScraper::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            XTwitterScraper::Models::WebhookReplayResponse,
            XTwitterScraper::Internal::AnyHash
          )
        end

      sig { returns(Integer) }
      attr_accessor :queued

      sig { params(queued: Integer).returns(T.attached_class) }
      def self.new(queued:)
      end

      sig { override.returns({ queued: Integer }) }
      def to_hash
      end
    end
  end
end
