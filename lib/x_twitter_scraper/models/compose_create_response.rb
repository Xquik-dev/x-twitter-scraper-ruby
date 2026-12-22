# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    # @see XTwitterScraper::Resources::Compose#create
    module ComposeCreateResponse
      extend XTwitterScraper::Internal::Type::Union

      variant -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult }

      variant -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeGenerationResult }

      variant -> { XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult }

      variant -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult }

      variant -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult }

      class ComposePrepareResult < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute content_rules
        #   Xquik editorial heuristics, ordered for the goal.
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ContentRule>]
        required :content_rules,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ContentRule] },
                 api_name: :contentRules

        # @!attribute engagement_multipliers
        #   Published engagement signal names. Production multipliers are not published.
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::EngagementMultiplier>]
        required :engagement_multipliers,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::EngagementMultiplier] },
                 api_name: :engagementMultipliers

        # @!attribute engagement_velocity
        #   Publication limit for timing and decay claims.
        #
        #   @return [String]
        required :engagement_velocity, String, api_name: :engagementVelocity

        # @!attribute follow_up_questions
        #
        #   @return [Array<String>]
        required :follow_up_questions,
                 XTwitterScraper::Internal::Type::ArrayOf[String],
                 api_name: :followUpQuestions

        # @!attribute intent_url
        #   X post intent seeded with the topic.
        #
        #   @return [String]
        required :intent_url, String, api_name: :intentUrl

        # @!attribute next_step
        #
        #   @return [String]
        required :next_step, String, api_name: :nextStep

        # @!attribute radar_recommendations
        #   Sources and guidance for researching a fresh post angle.
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation>]
        required :radar_recommendations,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation] },
                 api_name: :radarRecommendations

        # @!attribute scorer_weights
        #   Published signal names with unpublished weights as null.
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ScorerWeight>]
        required :scorer_weights,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ScorerWeight] },
                 api_name: :scorerWeights

        # @!attribute source
        #   Signal source and evidence limits.
        #
        #   @return [String]
        required :source, String

        # @!attribute top_penalties
        #   Negative engagement predictions in the public model.
        #
        #   @return [Array<String>]
        required :top_penalties, XTwitterScraper::Internal::Type::ArrayOf[String], api_name: :topPenalties

        # @!attribute saved_styles
        #   Style analyses saved to the account.
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle>, nil]
        optional :saved_styles,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle] },
                 api_name: :savedStyles

        # @!attribute style_note
        #   Next action when no cached style is available.
        #
        #   @return [String, nil]
        optional :style_note, String, api_name: :styleNote

        # @!attribute style_tweets
        #   Cached examples for the requested style username.
        #
        #   @return [Array<String>, nil]
        optional :style_tweets, XTwitterScraper::Internal::Type::ArrayOf[String], api_name: :styleTweets

        # @!method initialize(content_rules:, engagement_multipliers:, engagement_velocity:, follow_up_questions:, intent_url:, next_step:, radar_recommendations:, scorer_weights:, source:, top_penalties:, saved_styles: nil, style_note: nil, style_tweets: nil)
        #   @param content_rules [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ContentRule>] Xquik editorial heuristics, ordered for the goal.
        #
        #   @param engagement_multipliers [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::EngagementMultiplier>] Published engagement signal names. Production multipliers are not published.
        #
        #   @param engagement_velocity [String] Publication limit for timing and decay claims.
        #
        #   @param follow_up_questions [Array<String>]
        #
        #   @param intent_url [String] X post intent seeded with the topic.
        #
        #   @param next_step [String]
        #
        #   @param radar_recommendations [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation>] Sources and guidance for researching a fresh post angle.
        #
        #   @param scorer_weights [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ScorerWeight>] Published signal names with unpublished weights as null.
        #
        #   @param source [String] Signal source and evidence limits.
        #
        #   @param top_penalties [Array<String>] Negative engagement predictions in the public model.
        #
        #   @param saved_styles [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle>] Style analyses saved to the account.
        #
        #   @param style_note [String] Next action when no cached style is available.
        #
        #   @param style_tweets [Array<String>] Cached examples for the requested style username.

        class ContentRule < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute rule
          #
          #   @return [String]
          required :rule, String

          # @!method initialize(rule:)
          #   @param rule [String]
        end

        class EngagementMultiplier < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute action
          #   Human-readable published signal name.
          #
          #   @return [String]
          required :action, String

          # @!attribute multiplier
          #
          #   @return [Symbol, :"Source default. Production value can vary."]
          required :multiplier, const: :"Source default. Production value can vary."

          # @!method initialize(action:, multiplier: :"Source default. Production value can vary.")
          #   @param action [String] Human-readable published signal name.
          #
          #   @param multiplier [Symbol, :"Source default. Production value can vary."]
        end

        class RadarRecommendation < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute endpoint
          #   Radar endpoint for this source.
          #
          #   @return [String]
          required :endpoint, String

          # @!attribute guidance
          #   Source-specific drafting guidance.
          #
          #   @return [String]
          required :guidance, String

          # @!attribute source
          #
          #   @return [Symbol, XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source]
          required :source,
                   enum: -> { XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source }

          # @!attribute use_for
          #   Current-topic research this source supports.
          #
          #   @return [String]
          required :use_for, String, api_name: :useFor

          # @!method initialize(endpoint:, guidance:, source:, use_for:)
          #   @param endpoint [String] Radar endpoint for this source.
          #
          #   @param guidance [String] Source-specific drafting guidance.
          #
          #   @param source [Symbol, XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source]
          #
          #   @param use_for [String] Current-topic research this source supports.

          # @see XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation#source
          module Source
            extend XTwitterScraper::Internal::Type::Enum

            REDDIT = :reddit
            GITHUB = :github
            TRUSTMRR = :trustmrr
            HACKER_NEWS = :hacker_news
            GOOGLE_TRENDS = :google_trends
            WIKIPEDIA = :wikipedia
            POLYMARKET = :polymarket

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ScorerWeight < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute context
          #   Signal direction and publication limit.
          #
          #   @return [String]
          required :context, String

          # @!attribute signal
          #   Signal name from X's public ranking repository.
          #
          #   @return [String]
          required :signal, String

          # @!attribute weight
          #   X does not publish the production weight.
          #
          #   @return [nil]
          required :weight, NilClass

          # @!method initialize(context:, signal:, weight:)
          #   @param context [String] Signal direction and publication limit.
          #
          #   @param signal [String] Signal name from X's public ranking repository.
          #
          #   @param weight [nil] X does not publish the production weight.
        end

        class SavedStyle < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute tweet_count
          #
          #   @return [Integer]
          required :tweet_count, Integer, api_name: :tweetCount

          # @!attribute username
          #
          #   @return [String]
          required :username, String

          # @!method initialize(tweet_count:, username:)
          #   @param tweet_count [Integer]
          #   @param username [String]
        end
      end

      class ComposeRefineResult < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute composition_guidance
        #   Goal, tone, media, and editorial guidance.
        #
        #   @return [Array<String>]
        required :composition_guidance,
                 XTwitterScraper::Internal::Type::ArrayOf[String],
                 api_name: :compositionGuidance

        # @!attribute example_patterns
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult::ExamplePattern>]
        required :example_patterns,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult::ExamplePattern] },
                 api_name: :examplePatterns

        # @!attribute intent_url
        #   X post intent seeded with the topic.
        #
        #   @return [String]
        required :intent_url, String, api_name: :intentUrl

        # @!attribute next_step
        #
        #   @return [String]
        required :next_step, String, api_name: :nextStep

        # @!method initialize(composition_guidance:, example_patterns:, intent_url:, next_step:)
        #   @param composition_guidance [Array<String>] Goal, tone, media, and editorial guidance.
        #
        #   @param example_patterns [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult::ExamplePattern>]
        #
        #   @param intent_url [String] X post intent seeded with the topic.
        #
        #   @param next_step [String]

        class ExamplePattern < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute description
          #
          #   @return [String]
          required :description, String

          # @!attribute pattern
          #
          #   @return [String]
          required :pattern, String

          # @!method initialize(description:, pattern:)
          #   @param description [String]
          #   @param pattern [String]
        end
      end

      class ComposeScoreResult < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute checklist
        #   Deterministic editorial checks. Not a reach prediction.
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult::Checklist>]
        required :checklist,
                 -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult::Checklist] }

        # @!attribute next_step
        #
        #   @return [String]
        required :next_step, String, api_name: :nextStep

        # @!attribute passed
        #
        #   @return [Boolean]
        required :passed, XTwitterScraper::Internal::Type::Boolean

        # @!attribute passed_count
        #
        #   @return [Integer]
        required :passed_count, Integer, api_name: :passedCount

        # @!attribute top_suggestion
        #
        #   @return [String]
        required :top_suggestion, String, api_name: :topSuggestion

        # @!attribute total_checks
        #
        #   @return [Integer, 1]
        required :total_checks, const: 1, api_name: :totalChecks

        # @!attribute intent_url
        #   Present only when every check passes.
        #
        #   @return [String, nil]
        optional :intent_url, String, api_name: :intentUrl

        # @!method initialize(checklist:, next_step:, passed:, passed_count:, top_suggestion:, intent_url: nil, total_checks: 1)
        #   @param checklist [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult::Checklist>] Deterministic editorial checks. Not a reach prediction.
        #
        #   @param next_step [String]
        #
        #   @param passed [Boolean]
        #
        #   @param passed_count [Integer]
        #
        #   @param top_suggestion [String]
        #
        #   @param intent_url [String] Present only when every check passes.
        #
        #   @param total_checks [Integer, 1]

        class Checklist < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute factor
          #
          #   @return [String]
          required :factor, String

          # @!attribute passed
          #
          #   @return [Boolean]
          required :passed, XTwitterScraper::Internal::Type::Boolean

          # @!attribute suggestion
          #   Present only when the check fails.
          #
          #   @return [String, nil]
          optional :suggestion, String

          # @!method initialize(factor:, passed:, suggestion: nil)
          #   @param factor [String]
          #
          #   @param passed [Boolean]
          #
          #   @param suggestion [String] Present only when the check fails.
        end
      end

      class ComposeWritingResult < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute step
        #
        #   @return [Symbol, XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step]
        required :step, enum: -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step }

        # @!attribute generated
        #
        #   @return [Boolean]
        required :generated, XTwitterScraper::Internal::Type::Boolean

        # @!attribute credits_charged
        #
        #   @return [Integer]
        required :credits_charged, Integer, api_name: :creditsCharged

        # @!attribute before
        #   Scores before the rewrite, for the humanize step.
        #
        #   @return [XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores, nil]
        optional :before, -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores }

        # @!attribute drafts
        #   Verified posts in reading order. An empty list costs nothing.
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft>]
        required :drafts, -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft] }

        # @!attribute fallback_reason
        #
        #   @return [Symbol, XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason, nil]
        optional :fallback_reason, enum: -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason }, api_name: :fallbackReason

        # @!method initialize(step:, generated:, credits_charged:, drafts:, before: nil, fallback_reason: nil)
        #   Drafts and credit cost for the requested writing step.
        #
        #   @param step [Symbol, XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step]
        #
        #   @param generated [Boolean]
        #
        #   @param credits_charged [Integer]
        #
        #   @param drafts [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft>] Verified posts in reading order. An empty list costs nothing.
        #
        #   @param before [XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores] Scores before the rewrite, for the humanize step.
        #
        #   @param fallback_reason [Symbol, XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason]

        module Step
          extend XTwitterScraper::Internal::Type::Enum

          REPLY = :reply
          QUOTE = :quote
          HUMANIZE = :humanize
          THREAD = :thread
          HOOKS = :hooks

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        module FallbackReason
          extend XTwitterScraper::Internal::Type::Enum

          UNCONFIGURED = :unconfigured
          INFERENCE_UNAVAILABLE = :inference_unavailable
          DETECTOR_UNAVAILABLE = :detector_unavailable
          VOICE_GATE_UNAVAILABLE = :voice_gate_unavailable
          ALL_CANDIDATES_REJECTED = :all_candidates_rejected

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class ComposeGenerationResult < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute generated
        #
        #   @return [Boolean]
        required :generated, XTwitterScraper::Internal::Type::Boolean

        # @!attribute credits_charged
        #
        #   @return [Integer]
        required :credits_charged, Integer, api_name: :creditsCharged

        # @!attribute drafts
        #
        #   @return [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft>]
        required :drafts, -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft] }

        # @!attribute next_step
        #
        #   @return [String]
        required :next_step, String, api_name: :nextStep

        # @!attribute fallback_reason
        #
        #   @return [String, nil]
        optional :fallback_reason, String, api_name: :fallbackReason

        # @!method initialize(generated:, credits_charged:, drafts:, next_step:, fallback_reason: nil)
        #   Verified compose, generate or refine drafts with ranking details. Drafts that
        #   fail a check are left out. The request costs 1 credit if you receive any drafts.
        #   If every draft fails, drafts is empty and you pay nothing.
        #
        #   @param generated [Boolean]
        #
        #   @param credits_charged [Integer]
        #
        #   @param drafts [Array<XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft>]
        #
        #   @param next_step [String]
        #
        #   @param fallback_reason [String]
      end

      class ComposeVerifiedDraft < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute text
        #
        #   @return [String]
        required :text, String

        # @!attribute voice_gate
        #
        #   @return [XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate]
        required :voice_gate, -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate }, api_name: :voiceGate

        # @!attribute human_score
        #   Combined score for the verified draft, from 55 to 100.
        #
        #   @return [Float]
        required :human_score, Float, api_name: :humanScore

        # @!attribute detector_scores
        #   Each detector gives a score out of 100.
        #
        #   @return [XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores]
        required :detector_scores, -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores }, api_name: :detectorScores

        # @!method initialize(text:, voice_gate:, human_score:, detector_scores:)
        #   A draft that passed the voice check and all three detectors.
        #
        #   @param text [String]
        #
        #   @param voice_gate [XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate]
        #
        #   @param human_score [Float] Combined score for the verified draft, from 55 to 100.
        #
        #   @param detector_scores [XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores] Each detector gives a score out of 100.

        class VoiceGate < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute passed
          #
          #   @return [Boolean]
          required :passed, XTwitterScraper::Internal::Type::Boolean

          # @!attribute score
          #
          #   @return [Float]
          required :score, Float

          # @!method initialize(passed:, score:)
          #   @param passed [Boolean]
          #
          #   @param score [Float]
        end
      end

      class ComposeOriginalScores < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute human_score
        #   Combined detector score out of 100.
        #
        #   @return [Float]
        required :human_score, Float, api_name: :humanScore

        # @!attribute detector_scores
        #   Each detector gives a score out of 100.
        #
        #   @return [XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores]
        required :detector_scores, -> { XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores }, api_name: :detectorScores

        # @!method initialize(human_score:, detector_scores:)
        #   Scores before the rewrite, for the humanize step.
        #
        #   @param human_score [Float] Combined detector score out of 100.
        #
        #   @param detector_scores [XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores] Each detector gives a score out of 100.
      end

      class ComposeDetectorScores < XTwitterScraper::Internal::Type::BaseModel
        # @!attribute deberta
        #
        #   @return [Float]
        required :deberta, Float

        # @!attribute modernbert
        #
        #   @return [Float]
        required :modernbert, Float

        # @!attribute roberta
        #
        #   @return [Float]
        required :roberta, Float

        # @!method initialize(deberta:, modernbert:, roberta:)
        #   Each detector gives a score out of 100.
        #
        #   @param deberta [Float]
        #
        #   @param modernbert [Float]
        #
        #   @param roberta [Float]
      end

      # @!method self.variants
      #   @return [Array(XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult, XTwitterScraper::Models::ComposeCreateResponse::ComposeGenerationResult, XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult, XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult, XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult)]
    end
  end
end
