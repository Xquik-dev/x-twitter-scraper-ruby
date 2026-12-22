# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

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
      #
      # @overload create(body:, request_options: {})
      #
      # @param body [XTwitterScraper::Models::ComposeCreateParams::Body::ComposePrepareRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeScoreRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHumanizeRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeThreadRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHooksRequest]
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult, XTwitterScraper::Models::ComposeCreateResponse::ComposeGenerationResult, XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult, XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult, XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult]
      #
      # @see XTwitterScraper::Models::ComposeCreateParams
      def create(params)
        parsed, options = XTwitterScraper::ComposeCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "compose",
          body: parsed[:body],
          model: XTwitterScraper::Models::ComposeCreateResponse,
          options: options
        )
      end

      # @api private
      #
      # @param client [XTwitterScraper::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
