# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Resources
    # AI tweet composition, drafts, writing styles, and radar
    class Compose
      # Uses xai-org/x-algorithm facts to compose and refine text. The score step checks
      # text. It never predicts reach or engagement. Use reply or quote with targetText
      # or a saved tweetId. Compose checks your gallery & monitor events first and never
      # fetches from X. Use humanize to rewrite a draft. Use thread for 2 to 7 posts or
      # hooks for 3 to 5 openings. Set generate to true on compose or refine to request
      # drafts. Otherwise they return free guidance. Each post must pass the voice
      # check. It must also score at least 55 of 100 on all 3 detectors & combined.
      # Compose, generate & refine drop failing drafts and return the rest. Reply,
      # quote, humanize, thread and hooks return every post or none. A request costs 1
      # credit if you receive any drafts. If no draft passes or the service fails,
      # drafts is empty & free.
      sig do
        params(
          body:
            T.any(
              XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeScoreRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeGenerateRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeTargetTextRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeTargetIdRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeHumanizeRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeThreadRequest::OrHash,
              XTwitterScraper::ComposeCreateParams::Body::ComposeHooksRequest::OrHash
            ),
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::ComposeCreateResponse::Variants)
      end
      def create(body:, request_options: {})
      end

      # @api private
      sig { params(client: XTwitterScraper::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
