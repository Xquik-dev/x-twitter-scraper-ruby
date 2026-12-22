# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    module ComposeCreateResponse
      extend XTwitterScraper::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult,
            XTwitterScraper::Models::ComposeCreateResponse::ComposeGenerationResult,
            XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult,
            XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult,
            XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult
          )
        end

      class ComposePrepareResult < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult,
              XTwitterScraper::Internal::AnyHash
            )
          end

        # Xquik editorial heuristics, ordered for the goal.
        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ContentRule
            ]
          )
        end
        attr_accessor :content_rules

        # Published engagement signal names. Production multipliers are not published.
        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::EngagementMultiplier
            ]
          )
        end
        attr_accessor :engagement_multipliers

        # Publication limit for timing and decay claims.
        sig { returns(String) }
        attr_accessor :engagement_velocity

        sig { returns(T::Array[String]) }
        attr_accessor :follow_up_questions

        # X post intent seeded with the topic.
        sig { returns(String) }
        attr_accessor :intent_url

        sig { returns(String) }
        attr_accessor :next_step

        # Sources and guidance for researching a fresh post angle.
        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation
            ]
          )
        end
        attr_accessor :radar_recommendations

        # Published signal names with unpublished weights as null.
        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ScorerWeight
            ]
          )
        end
        attr_accessor :scorer_weights

        # Signal source and evidence limits.
        sig { returns(String) }
        attr_accessor :source

        # Negative engagement predictions in the public model.
        sig { returns(T::Array[String]) }
        attr_accessor :top_penalties

        # Style analyses saved to the account.
        sig do
          returns(
            T.nilable(
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle
              ]
            )
          )
        end
        attr_reader :saved_styles

        sig do
          params(
            saved_styles:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle::OrHash
              ]
          ).void
        end
        attr_writer :saved_styles

        # Next action when no cached style is available.
        sig { returns(T.nilable(String)) }
        attr_reader :style_note

        sig { params(style_note: String).void }
        attr_writer :style_note

        # Cached examples for the requested style username.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :style_tweets

        sig { params(style_tweets: T::Array[String]).void }
        attr_writer :style_tweets

        sig do
          params(
            content_rules:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ContentRule::OrHash
              ],
            engagement_multipliers:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::EngagementMultiplier::OrHash
              ],
            engagement_velocity: String,
            follow_up_questions: T::Array[String],
            intent_url: String,
            next_step: String,
            radar_recommendations:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::OrHash
              ],
            scorer_weights:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ScorerWeight::OrHash
              ],
            source: String,
            top_penalties: T::Array[String],
            saved_styles:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle::OrHash
              ],
            style_note: String,
            style_tweets: T::Array[String]
          ).returns(T.attached_class)
        end
        def self.new(
          # Xquik editorial heuristics, ordered for the goal.
          content_rules:,
          # Published engagement signal names. Production multipliers are not published.
          engagement_multipliers:,
          # Publication limit for timing and decay claims.
          engagement_velocity:,
          follow_up_questions:,
          # X post intent seeded with the topic.
          intent_url:,
          next_step:,
          # Sources and guidance for researching a fresh post angle.
          radar_recommendations:,
          # Published signal names with unpublished weights as null.
          scorer_weights:,
          # Signal source and evidence limits.
          source:,
          # Negative engagement predictions in the public model.
          top_penalties:,
          # Style analyses saved to the account.
          saved_styles: nil,
          # Next action when no cached style is available.
          style_note: nil,
          # Cached examples for the requested style username.
          style_tweets: nil
        )
        end

        sig do
          override.returns(
            {
              content_rules:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ContentRule
                ],
              engagement_multipliers:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::EngagementMultiplier
                ],
              engagement_velocity: String,
              follow_up_questions: T::Array[String],
              intent_url: String,
              next_step: String,
              radar_recommendations:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation
                ],
              scorer_weights:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ScorerWeight
                ],
              source: String,
              top_penalties: T::Array[String],
              saved_styles:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle
                ],
              style_note: String,
              style_tweets: T::Array[String]
            }
          )
        end
        def to_hash
        end

        class ContentRule < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ContentRule,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :rule

          sig { params(rule: String).returns(T.attached_class) }
          def self.new(rule:)
          end

          sig { override.returns({ rule: String }) }
          def to_hash
          end
        end

        class EngagementMultiplier < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::EngagementMultiplier,
                XTwitterScraper::Internal::AnyHash
              )
            end

          # Human-readable published signal name.
          sig { returns(String) }
          attr_accessor :action

          sig { returns(Symbol) }
          attr_accessor :multiplier

          sig do
            params(action: String, multiplier: Symbol).returns(T.attached_class)
          end
          def self.new(
            # Human-readable published signal name.
            action:,
            multiplier: :"Source default. Production value can vary."
          )
          end

          sig { override.returns({ action: String, multiplier: Symbol }) }
          def to_hash
          end
        end

        class RadarRecommendation < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation,
                XTwitterScraper::Internal::AnyHash
              )
            end

          # Radar endpoint for this source.
          sig { returns(String) }
          attr_accessor :endpoint

          # Source-specific drafting guidance.
          sig { returns(String) }
          attr_accessor :guidance

          sig do
            returns(
              XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
            )
          end
          attr_accessor :source

          # Current-topic research this source supports.
          sig { returns(String) }
          attr_accessor :use_for

          sig do
            params(
              endpoint: String,
              guidance: String,
              source:
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::OrSymbol,
              use_for: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Radar endpoint for this source.
            endpoint:,
            # Source-specific drafting guidance.
            guidance:,
            source:,
            # Current-topic research this source supports.
            use_for:
          )
          end

          sig do
            override.returns(
              {
                endpoint: String,
                guidance: String,
                source:
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol,
                use_for: String
              }
            )
          end
          def to_hash
          end

          module Source
            extend XTwitterScraper::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            REDDIT =
              T.let(
                :reddit,
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
              )
            GITHUB =
              T.let(
                :github,
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
              )
            TRUSTMRR =
              T.let(
                :trustmrr,
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
              )
            HACKER_NEWS =
              T.let(
                :hacker_news,
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
              )
            GOOGLE_TRENDS =
              T.let(
                :google_trends,
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
              )
            WIKIPEDIA =
              T.let(
                :wikipedia,
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
              )
            POLYMARKET =
              T.let(
                :polymarket,
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::RadarRecommendation::Source::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ScorerWeight < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::ScorerWeight,
                XTwitterScraper::Internal::AnyHash
              )
            end

          # Signal direction and publication limit.
          sig { returns(String) }
          attr_accessor :context

          # Signal name from X's public ranking repository.
          sig { returns(String) }
          attr_accessor :signal

          # X does not publish the production weight.
          sig { returns(NilClass) }
          attr_accessor :weight

          sig do
            params(context: String, signal: String, weight: NilClass).returns(
              T.attached_class
            )
          end
          def self.new(
            # Signal direction and publication limit.
            context:,
            # Signal name from X's public ranking repository.
            signal:,
            # X does not publish the production weight.
            weight:
          )
          end

          sig do
            override.returns(
              { context: String, signal: String, weight: NilClass }
            )
          end
          def to_hash
          end
        end

        class SavedStyle < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposePrepareResult::SavedStyle,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(Integer) }
          attr_accessor :tweet_count

          sig { returns(String) }
          attr_accessor :username

          sig do
            params(tweet_count: Integer, username: String).returns(
              T.attached_class
            )
          end
          def self.new(tweet_count:, username:)
          end

          sig { override.returns({ tweet_count: Integer, username: String }) }
          def to_hash
          end
        end
      end

      class ComposeRefineResult < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult,
              XTwitterScraper::Internal::AnyHash
            )
          end

        # Goal, tone, media, and editorial guidance.
        sig { returns(T::Array[String]) }
        attr_accessor :composition_guidance

        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult::ExamplePattern
            ]
          )
        end
        attr_accessor :example_patterns

        # X post intent seeded with the topic.
        sig { returns(String) }
        attr_accessor :intent_url

        sig { returns(String) }
        attr_accessor :next_step

        sig do
          params(
            composition_guidance: T::Array[String],
            example_patterns:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult::ExamplePattern::OrHash
              ],
            intent_url: String,
            next_step: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Goal, tone, media, and editorial guidance.
          composition_guidance:,
          example_patterns:,
          # X post intent seeded with the topic.
          intent_url:,
          next_step:
        )
        end

        sig do
          override.returns(
            {
              composition_guidance: T::Array[String],
              example_patterns:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult::ExamplePattern
                ],
              intent_url: String,
              next_step: String
            }
          )
        end
        def to_hash
        end

        class ExamplePattern < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposeRefineResult::ExamplePattern,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :description

          sig { returns(String) }
          attr_accessor :pattern

          sig do
            params(description: String, pattern: String).returns(
              T.attached_class
            )
          end
          def self.new(description:, pattern:)
          end

          sig { override.returns({ description: String, pattern: String }) }
          def to_hash
          end
        end
      end

      class ComposeScoreResult < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult,
              XTwitterScraper::Internal::AnyHash
            )
          end

        # Deterministic editorial checks. Not a reach prediction.
        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult::Checklist
            ]
          )
        end
        attr_accessor :checklist

        sig { returns(String) }
        attr_accessor :next_step

        sig { returns(T::Boolean) }
        attr_accessor :passed

        sig { returns(Integer) }
        attr_accessor :passed_count

        sig { returns(String) }
        attr_accessor :top_suggestion

        sig { returns(Integer) }
        attr_accessor :total_checks

        # Present only when every check passes.
        sig { returns(T.nilable(String)) }
        attr_reader :intent_url

        sig { params(intent_url: String).void }
        attr_writer :intent_url

        sig do
          params(
            checklist:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult::Checklist::OrHash
              ],
            next_step: String,
            passed: T::Boolean,
            passed_count: Integer,
            top_suggestion: String,
            intent_url: String,
            total_checks: Integer
          ).returns(T.attached_class)
        end
        def self.new(
          # Deterministic editorial checks. Not a reach prediction.
          checklist:,
          next_step:,
          passed:,
          passed_count:,
          top_suggestion:,
          # Present only when every check passes.
          intent_url: nil,
          total_checks: 1
        )
        end

        sig do
          override.returns(
            {
              checklist:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult::Checklist
                ],
              next_step: String,
              passed: T::Boolean,
              passed_count: Integer,
              top_suggestion: String,
              total_checks: Integer,
              intent_url: String
            }
          )
        end
        def to_hash
        end

        class Checklist < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposeScoreResult::Checklist,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :factor

          sig { returns(T::Boolean) }
          attr_accessor :passed

          # Present only when the check fails.
          sig { returns(T.nilable(String)) }
          attr_reader :suggestion

          sig { params(suggestion: String).void }
          attr_writer :suggestion

          sig do
            params(
              factor: String,
              passed: T::Boolean,
              suggestion: String
            ).returns(T.attached_class)
          end
          def self.new(
            factor:,
            passed:,
            # Present only when the check fails.
            suggestion: nil
          )
          end

          sig do
            override.returns(
              { factor: String, passed: T::Boolean, suggestion: String }
            )
          end
          def to_hash
          end
        end
      end

      class ComposeWritingResult < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult,
              XTwitterScraper::Internal::AnyHash
            )
          end

        sig do
          returns(
            XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol
          )
        end
        attr_reader :step

        sig do
          params(
            step:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::OrSymbol
          ).void
        end
        attr_writer :step

        sig { returns(T::Boolean) }
        attr_accessor :generated

        sig { returns(Integer) }
        attr_accessor :credits_charged

        # Scores before the rewrite, for the humanize step.
        sig do
          returns(
            T.nilable(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores
            )
          )
        end
        attr_reader :before

        sig do
          params(
            before:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores::OrHash
          ).void
        end
        attr_writer :before

        # Verified posts in reading order. An empty list costs nothing.
        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft
            ]
          )
        end
        attr_reader :drafts

        sig do
          params(
            drafts:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::OrHash
              ]
          ).void
        end
        attr_writer :drafts

        sig do
          returns(
            T.nilable(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
            )
          )
        end
        attr_reader :fallback_reason

        sig do
          params(
            fallback_reason:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::OrSymbol
          ).void
        end
        attr_writer :fallback_reason

        sig do
          params(
            step:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::OrSymbol,
            generated: T::Boolean,
            credits_charged: Integer,
            drafts:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::OrHash
              ],
            before:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores::OrHash,
            fallback_reason:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          step:,
          generated:,
          credits_charged:,
          # Verified posts in reading order. An empty list costs nothing.
          drafts:,
          # Scores before the rewrite, for the humanize step.
          before: nil,
          fallback_reason: nil
        )
        end

        sig do
          override.returns(
            {
              step:
                XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol,
              generated: T::Boolean,
              credits_charged: Integer,
              before:
                XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores,
              drafts:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft
                ],
              fallback_reason:
                XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Step
          extend XTwitterScraper::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          REPLY =
            T.let(
              :reply,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol
            )
          QUOTE =
            T.let(
              :quote,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol
            )
          HUMANIZE =
            T.let(
              :humanize,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol
            )
          THREAD =
            T.let(
              :thread,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol
            )
          HOOKS =
            T.let(
              :hooks,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::Step::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        module FallbackReason
          extend XTwitterScraper::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          UNCONFIGURED =
            T.let(
              :unconfigured,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
            )
          INFERENCE_UNAVAILABLE =
            T.let(
              :inference_unavailable,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
            )
          DETECTOR_UNAVAILABLE =
            T.let(
              :detector_unavailable,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
            )
          VOICE_GATE_UNAVAILABLE =
            T.let(
              :voice_gate_unavailable,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
            )
          ALL_CANDIDATES_REJECTED =
            T.let(
              :all_candidates_rejected,
              XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeWritingResult::FallbackReason::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class ComposeGenerationResult < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeGenerationResult,
              XTwitterScraper::Internal::AnyHash
            )
          end

        sig { returns(T::Boolean) }
        attr_accessor :generated

        sig { returns(Integer) }
        attr_accessor :credits_charged

        sig do
          returns(
            T::Array[
              XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft
            ]
          )
        end
        attr_reader :drafts

        sig do
          params(
            drafts:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::OrHash
              ]
          ).void
        end
        attr_writer :drafts

        sig { returns(String) }
        attr_accessor :next_step

        sig { returns(T.nilable(String)) }
        attr_reader :fallback_reason

        sig { params(fallback_reason: String).void }
        attr_writer :fallback_reason

        sig do
          params(
            generated: T::Boolean,
            credits_charged: Integer,
            drafts:
              T::Array[
                XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::OrHash
              ],
            next_step: String,
            fallback_reason: String
          ).returns(T.attached_class)
        end
        def self.new(
          generated:,
          credits_charged:,
          drafts:,
          next_step:,
          fallback_reason: nil
        )
        end

        sig do
          override.returns(
            {
              generated: T::Boolean,
              credits_charged: Integer,
              drafts:
                T::Array[
                  XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft
                ],
              next_step: String,
              fallback_reason: String
            }
          )
        end
        def to_hash
        end
      end

      class ComposeVerifiedDraft < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft,
              XTwitterScraper::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :text

        sig do
          returns(
            XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate
          )
        end
        attr_reader :voice_gate

        sig do
          params(
            voice_gate:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate::OrHash
          ).void
        end
        attr_writer :voice_gate

        # Combined score for the verified draft, from 55 to 100.
        sig { returns(Float) }
        attr_accessor :human_score

        # Each detector gives a score out of 100.
        sig do
          returns(
            XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores
          )
        end
        attr_reader :detector_scores

        sig do
          params(
            detector_scores:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores::OrHash
          ).void
        end
        attr_writer :detector_scores

        sig do
          params(
            text: String,
            voice_gate:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate::OrHash,
            human_score: Float,
            detector_scores:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          text:,
          voice_gate:,
          # Combined score for the verified draft, from 55 to 100.
          human_score:,
          # Each detector gives a score out of 100.
          detector_scores:
        )
        end

        sig do
          override.returns(
            {
              text: String,
              voice_gate:
                XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate,
              human_score: Float,
              detector_scores:
                XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores
            }
          )
        end
        def to_hash
        end

        class VoiceGate < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateResponse::ComposeVerifiedDraft::VoiceGate,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(T::Boolean) }
          attr_accessor :passed

          sig { returns(Float) }
          attr_accessor :score

          sig do
            params(passed: T::Boolean, score: Float).returns(T.attached_class)
          end
          def self.new(passed:, score:)
          end

          sig { override.returns({ passed: T::Boolean, score: Float }) }
          def to_hash
          end
        end
      end

      class ComposeOriginalScores < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeOriginalScores,
              XTwitterScraper::Internal::AnyHash
            )
          end

        # Combined detector score out of 100.
        sig { returns(Float) }
        attr_accessor :human_score

        # Each detector gives a score out of 100.
        sig do
          returns(
            XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores
          )
        end
        attr_reader :detector_scores

        sig do
          params(
            detector_scores:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores::OrHash
          ).void
        end
        attr_writer :detector_scores

        sig do
          params(
            human_score: Float,
            detector_scores:
              XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Combined detector score out of 100.
          human_score:,
          # Each detector gives a score out of 100.
          detector_scores:
        )
        end

        sig do
          override.returns(
            {
              human_score: Float,
              detector_scores:
                XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores
            }
          )
        end
        def to_hash
        end
      end

      class ComposeDetectorScores < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::ComposeCreateResponse::ComposeDetectorScores,
              XTwitterScraper::Internal::AnyHash
            )
          end

        sig { returns(Float) }
        attr_accessor :deberta

        sig { returns(Float) }
        attr_accessor :modernbert

        sig { returns(Float) }
        attr_accessor :roberta

        sig do
          params(deberta: Float, modernbert: Float, roberta: Float).returns(
            T.attached_class
          )
        end
        def self.new(deberta:, modernbert:, roberta:)
        end

        sig do
          override.returns(
            { deberta: Float, modernbert: Float, roberta: Float }
          )
        end
        def to_hash
        end
      end

      sig do
        override.returns(
          T::Array[XTwitterScraper::Models::ComposeCreateResponse::Variants]
        )
      end
      def self.variants
      end
    end
  end
end
