# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    class ComposeCreateParams < XTwitterScraper::Internal::Type::BaseModel
      extend XTwitterScraper::Internal::Type::RequestParameters::Converter
      include XTwitterScraper::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            XTwitterScraper::ComposeCreateParams,
            XTwitterScraper::Internal::AnyHash
          )
        end

      sig do
        returns(
          T.any(
            XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeScoreRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeGenerateRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeTargetTextRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeTargetIdRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeHumanizeRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeThreadRequest,
            XTwitterScraper::ComposeCreateParams::Body::ComposeHooksRequest
          )
        )
      end
      attr_accessor :body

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
        ).returns(T.attached_class)
      end
      def self.new(body:, request_options: {})
      end

      sig do
        override.returns(
          {
            body:
              T.any(
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeScoreRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeGenerateRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeTargetTextRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeTargetIdRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeHumanizeRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeThreadRequest,
                XTwitterScraper::ComposeCreateParams::Body::ComposeHooksRequest
              ),
            request_options: XTwitterScraper::RequestOptions
          }
        )
      end
      def to_hash
      end

      module Body
        extend XTwitterScraper::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeScoreRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeGenerateRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeTargetTextRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeTargetIdRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeHumanizeRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeThreadRequest,
              XTwitterScraper::ComposeCreateParams::Body::ComposeHooksRequest
            )
          end

        class ComposePrepareRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :step

          # Subject for the post.
          sig { returns(String) }
          attr_accessor :topic

          # Editorial goal used to order the rules and questions.
          sig do
            returns(
              T.nilable(
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::OrSymbol
              )
            )
          end
          attr_reader :goal

          sig do
            params(
              goal:
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::OrSymbol
            ).void
          end
          attr_writer :goal

          # Username from a style analysis saved to this account.
          sig { returns(T.nilable(String)) }
          attr_reader :style_username

          sig { params(style_username: String).void }
          attr_writer :style_username

          # Maximum number of drafts to return. You may receive fewer, since drafts that
          # fail a check are left out.
          sig { returns(T.nilable(Integer)) }
          attr_reader :candidate_count

          sig { params(candidate_count: Integer).void }
          attr_writer :candidate_count

          # Set to true with compose to request drafts. The generate step always requests
          # drafts. Costs 1 credit if any draft passes, or 0 if all fail.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :generate

          sig { params(generate: T::Boolean).void }
          attr_writer :generate

          sig do
            params(
              topic: String,
              goal:
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::OrSymbol,
              style_username: String,
              candidate_count: Integer,
              generate: T::Boolean,
              step: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Subject for the post.
            topic:,
            # Editorial goal used to order the rules and questions.
            goal: nil,
            # Username from a style analysis saved to this account.
            style_username: nil,
            # Maximum number of drafts to return. You may receive fewer, since drafts that
            # fail a check are left out.
            candidate_count: nil,
            # Set to true with compose to request drafts. The generate step always requests
            # drafts. Costs 1 credit if any draft passes, or 0 if all fail.
            generate: nil,
            step: :compose
          )
          end

          sig do
            override.returns(
              {
                step: Symbol,
                topic: String,
                goal:
                  XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::OrSymbol,
                style_username: String,
                candidate_count: Integer,
                generate: T::Boolean
              }
            )
          end
          def to_hash
          end

          # Editorial goal used to order the rules and questions.
          module Goal
            extend XTwitterScraper::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENGAGEMENT =
              T.let(
                :engagement,
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::TaggedSymbol
              )
            FOLLOWERS =
              T.let(
                :followers,
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::TaggedSymbol
              )
            AUTHORITY =
              T.let(
                :authority,
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::TaggedSymbol
              )
            CONVERSATION =
              T.let(
                :conversation,
                XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ComposeRefineRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          # Editorial goal for the guidance.
          sig do
            returns(
              XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::OrSymbol
            )
          end
          attr_accessor :goal

          sig { returns(Symbol) }
          attr_accessor :step

          # Requested writing tone.
          sig { returns(String) }
          attr_accessor :tone

          # Subject for the post.
          sig { returns(String) }
          attr_accessor :topic

          # Audience, constraints, sources, or other writing context.
          sig { returns(T.nilable(String)) }
          attr_reader :additional_context

          sig { params(additional_context: String).void }
          attr_writer :additional_context

          # Specific action the draft should request.
          sig { returns(T.nilable(String)) }
          attr_reader :call_to_action

          sig { params(call_to_action: String).void }
          attr_writer :call_to_action

          # Planned media type.
          sig do
            returns(
              T.nilable(
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::OrSymbol
              )
            )
          end
          attr_reader :media_type

          sig do
            params(
              media_type:
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::OrSymbol
            ).void
          end
          attr_writer :media_type

          # Maximum number of drafts to return when you generate a revision. You receive
          # only the drafts that pass every check.
          sig { returns(T.nilable(Integer)) }
          attr_reader :candidate_count

          sig { params(candidate_count: Integer).void }
          attr_writer :candidate_count

          # Set to true to generate drafts from the revised plan. Leave it false for free
          # guidance.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :generate

          sig { params(generate: T::Boolean).void }
          attr_writer :generate

          sig do
            params(
              goal:
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::OrSymbol,
              tone: String,
              topic: String,
              additional_context: String,
              call_to_action: String,
              media_type:
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::OrSymbol,
              candidate_count: Integer,
              generate: T::Boolean,
              step: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Editorial goal for the guidance.
            goal:,
            # Requested writing tone.
            tone:,
            # Subject for the post.
            topic:,
            # Audience, constraints, sources, or other writing context.
            additional_context: nil,
            # Specific action the draft should request.
            call_to_action: nil,
            # Planned media type.
            media_type: nil,
            # Maximum number of drafts to return when you generate a revision. You receive
            # only the drafts that pass every check.
            candidate_count: nil,
            # Set to true to generate drafts from the revised plan. Leave it false for free
            # guidance.
            generate: nil,
            step: :refine
          )
          end

          sig do
            override.returns(
              {
                goal:
                  XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::OrSymbol,
                step: Symbol,
                tone: String,
                topic: String,
                additional_context: String,
                call_to_action: String,
                media_type:
                  XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::OrSymbol,
                candidate_count: Integer,
                generate: T::Boolean
              }
            )
          end
          def to_hash
          end

          # Editorial goal for the guidance.
          module Goal
            extend XTwitterScraper::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENGAGEMENT =
              T.let(
                :engagement,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::TaggedSymbol
              )
            FOLLOWERS =
              T.let(
                :followers,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::TaggedSymbol
              )
            AUTHORITY =
              T.let(
                :authority,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::TaggedSymbol
              )
            CONVERSATION =
              T.let(
                :conversation,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Planned media type.
          module MediaType
            extend XTwitterScraper::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PHOTO =
              T.let(
                :photo,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::TaggedSymbol
              )
            VIDEO =
              T.let(
                :video,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::TaggedSymbol
              )
            NONE =
              T.let(
                :none,
                XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ComposeScoreRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::ComposeCreateParams::Body::ComposeScoreRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          # Full post text for deterministic editorial checks.
          sig { returns(String) }
          attr_accessor :draft

          sig { returns(Symbol) }
          attr_accessor :step

          # Accepted for backward compatibility. No guidance uses it.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :has_link

          sig { params(has_link: T::Boolean).void }
          attr_writer :has_link

          # Accepted for backward compatibility. Text checks ignore this field.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :has_media

          sig { params(has_media: T::Boolean).void }
          attr_writer :has_media

          sig do
            params(
              draft: String,
              has_link: T::Boolean,
              has_media: T::Boolean,
              step: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Full post text for deterministic editorial checks.
            draft:,
            # Accepted for backward compatibility. No guidance uses it.
            has_link: nil,
            # Accepted for backward compatibility. Text checks ignore this field.
            has_media: nil,
            step: :score
          )
          end

          sig do
            override.returns(
              {
                draft: String,
                step: Symbol,
                has_link: T::Boolean,
                has_media: T::Boolean
              }
            )
          end
          def to_hash
          end
        end

        class ComposeGenerateRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          # Subject for the post.
          sig { returns(String) }
          attr_accessor :topic

          # Maximum number of drafts to return. You may receive fewer, since drafts that
          # fail a check are left out.
          sig { returns(T.nilable(Integer)) }
          attr_reader :candidate_count

          sig { params(candidate_count: Integer).void }
          attr_writer :candidate_count

          # User goal used for 1 follow-up question.
          sig do
            returns(
              T.nilable(
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::TaggedSymbol
              )
            )
          end
          attr_reader :goal

          sig do
            params(
              goal:
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::OrSymbol
            ).void
          end
          attr_writer :goal

          # Username from a style analysis saved to this account.
          sig { returns(T.nilable(String)) }
          attr_reader :style_username

          sig { params(style_username: String).void }
          attr_writer :style_username

          sig { returns(Symbol) }
          attr_accessor :step

          sig do
            params(
              topic: String,
              candidate_count: Integer,
              goal:
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::OrSymbol,
              style_username: String,
              step: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Subject for the post.
            topic:,
            # Maximum number of drafts to return. You may receive fewer, since drafts that
            # fail a check are left out.
            candidate_count: nil,
            # User goal used for 1 follow-up question.
            goal: nil,
            # Username from a style analysis saved to this account.
            style_username: nil,
            step: :generate
          )
          end

          sig do
            override.returns(
              {
                topic: String,
                candidate_count: Integer,
                goal:
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::TaggedSymbol,
                style_username: String,
                step: Symbol
              }
            )
          end
          def to_hash
          end

          # User goal used for 1 follow-up question.
          module Goal
            extend XTwitterScraper::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENGAGEMENT =
              T.let(
                :engagement,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::TaggedSymbol
              )
            FOLLOWERS =
              T.let(
                :followers,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::TaggedSymbol
              )
            AUTHORITY =
              T.let(
                :authority,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::TaggedSymbol
              )
            CONVERSATION =
              T.let(
                :conversation,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ComposeTargetTextRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig do
            returns(
              XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step::TaggedSymbol
            )
          end
          attr_reader :step

          sig do
            params(
              step:
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step::OrSymbol
            ).void
          end
          attr_writer :step

          # Text of the post to answer or quote. Omit tweetId.
          sig { returns(String) }
          attr_accessor :target_text

          # Add facts or a language note like "Write in Spanish". By default, the reply or
          # quote uses the post's language.
          sig { returns(T.nilable(String)) }
          attr_reader :additional_context

          sig { params(additional_context: String).void }
          attr_writer :additional_context

          # Writing style saved to your account.
          sig { returns(T.nilable(String)) }
          attr_reader :style_username

          sig { params(style_username: String).void }
          attr_writer :style_username

          # Requested tone.
          sig { returns(T.nilable(String)) }
          attr_reader :tone

          sig { params(tone: String).void }
          attr_writer :tone

          sig do
            params(
              step:
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step::OrSymbol,
              target_text: String,
              additional_context: String,
              style_username: String,
              tone: String
            ).returns(T.attached_class)
          end
          def self.new(
            step:,
            # Text of the post to answer or quote. Omit tweetId.
            target_text:,
            # Add facts or a language note like "Write in Spanish". By default, the reply or
            # quote uses the post's language.
            additional_context: nil,
            # Writing style saved to your account.
            style_username: nil,
            # Requested tone.
            tone: nil
          )
          end

          sig do
            override.returns(
              {
                step:
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step::TaggedSymbol,
                target_text: String,
                additional_context: String,
                style_username: String,
                tone: String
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
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            REPLY =
              T.let(
                :reply,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step::TaggedSymbol
              )
            QUOTE =
              T.let(
                :quote,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ComposeTargetIdRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig do
            returns(
              XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step::TaggedSymbol
            )
          end
          attr_reader :step

          sig do
            params(
              step:
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step::OrSymbol
            ).void
          end
          attr_writer :step

          # ID of a post in your gallery or monitor events. Omit targetText. For other
          # posts, send only the text in targetText.
          sig { returns(String) }
          attr_accessor :tweet_id

          # Add context or a language note like "Write in Spanish". By default, the reply or
          # quote uses the saved post's language.
          sig { returns(T.nilable(String)) }
          attr_reader :additional_context

          sig { params(additional_context: String).void }
          attr_writer :additional_context

          # Username whose saved style guides your response.
          sig { returns(T.nilable(String)) }
          attr_reader :style_username

          sig { params(style_username: String).void }
          attr_writer :style_username

          # How the reply or quote should sound.
          sig { returns(T.nilable(String)) }
          attr_reader :tone

          sig { params(tone: String).void }
          attr_writer :tone

          sig do
            params(
              step:
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step::OrSymbol,
              tweet_id: String,
              additional_context: String,
              style_username: String,
              tone: String
            ).returns(T.attached_class)
          end
          def self.new(
            step:,
            # ID of a post in your gallery or monitor events. Omit targetText. For other
            # posts, send only the text in targetText.
            tweet_id:,
            # Add context or a language note like "Write in Spanish". By default, the reply or
            # quote uses the saved post's language.
            additional_context: nil,
            # Username whose saved style guides your response.
            style_username: nil,
            # How the reply or quote should sound.
            tone: nil
          )
          end

          sig do
            override.returns(
              {
                step:
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step::TaggedSymbol,
                tweet_id: String,
                additional_context: String,
                style_username: String,
                tone: String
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
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            REPLY =
              T.let(
                :reply,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step::TaggedSymbol
              )
            QUOTE =
              T.let(
                :quote,
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class ComposeHumanizeRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHumanizeRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :step

          # Draft to rewrite without changing its facts.
          sig { returns(String) }
          attr_accessor :draft

          # List details to keep or add a note like "Write in Spanish". By default, the
          # rewrite keeps the original draft's language.
          sig { returns(T.nilable(String)) }
          attr_reader :additional_context

          sig { params(additional_context: String).void }
          attr_writer :additional_context

          # Username whose saved style guides the rewrite.
          sig { returns(T.nilable(String)) }
          attr_reader :style_username

          sig { params(style_username: String).void }
          attr_writer :style_username

          # Tone to use for the revised draft.
          sig { returns(T.nilable(String)) }
          attr_reader :tone

          sig { params(tone: String).void }
          attr_writer :tone

          sig do
            params(
              draft: String,
              additional_context: String,
              style_username: String,
              tone: String,
              step: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Draft to rewrite without changing its facts.
            draft:,
            # List details to keep or add a note like "Write in Spanish". By default, the
            # rewrite keeps the original draft's language.
            additional_context: nil,
            # Username whose saved style guides the rewrite.
            style_username: nil,
            # Tone to use for the revised draft.
            tone: nil,
            step: :humanize
          )
          end

          sig do
            override.returns(
              {
                step: Symbol,
                draft: String,
                additional_context: String,
                style_username: String,
                tone: String
              }
            )
          end
          def to_hash
          end
        end

        class ComposeThreadRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeThreadRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :step

          # Subject and facts for an ordered thread.
          sig { returns(String) }
          attr_accessor :topic

          # Number of posts in the thread. The default is 3.
          sig { returns(T.nilable(Integer)) }
          attr_reader :count

          sig { params(count: Integer).void }
          attr_writer :count

          # Add facts or a language note like "Write in Spanish". By default, every post
          # uses the topic's language.
          sig { returns(T.nilable(String)) }
          attr_reader :additional_context

          sig { params(additional_context: String).void }
          attr_writer :additional_context

          # Username whose saved style applies to the whole thread.
          sig { returns(T.nilable(String)) }
          attr_reader :style_username

          sig { params(style_username: String).void }
          attr_writer :style_username

          # Tone to maintain across the posts.
          sig { returns(T.nilable(String)) }
          attr_reader :tone

          sig { params(tone: String).void }
          attr_writer :tone

          sig do
            params(
              topic: String,
              count: Integer,
              additional_context: String,
              style_username: String,
              tone: String,
              step: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Subject and facts for an ordered thread.
            topic:,
            # Number of posts in the thread. The default is 3.
            count: nil,
            # Add facts or a language note like "Write in Spanish". By default, every post
            # uses the topic's language.
            additional_context: nil,
            # Username whose saved style applies to the whole thread.
            style_username: nil,
            # Tone to maintain across the posts.
            tone: nil,
            step: :thread
          )
          end

          sig do
            override.returns(
              {
                step: Symbol,
                topic: String,
                count: Integer,
                additional_context: String,
                style_username: String,
                tone: String
              }
            )
          end
          def to_hash
          end
        end

        class ComposeHooksRequest < XTwitterScraper::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHooksRequest,
                XTwitterScraper::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :step

          # Topic, trend or post for distinct openings.
          sig { returns(String) }
          attr_accessor :topic

          # Number of distinct openings. The default is 3.
          sig { returns(T.nilable(Integer)) }
          attr_reader :count

          sig { params(count: Integer).void }
          attr_writer :count

          # Add angles or a language note like "Write in Spanish". By default, every opening
          # uses the topic's language.
          sig { returns(T.nilable(String)) }
          attr_reader :additional_context

          sig { params(additional_context: String).void }
          attr_writer :additional_context

          # Username whose saved style guides each opening.
          sig { returns(T.nilable(String)) }
          attr_reader :style_username

          sig { params(style_username: String).void }
          attr_writer :style_username

          # Tone for the opening lines.
          sig { returns(T.nilable(String)) }
          attr_reader :tone

          sig { params(tone: String).void }
          attr_writer :tone

          sig do
            params(
              topic: String,
              count: Integer,
              additional_context: String,
              style_username: String,
              tone: String,
              step: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Topic, trend or post for distinct openings.
            topic:,
            # Number of distinct openings. The default is 3.
            count: nil,
            # Add angles or a language note like "Write in Spanish". By default, every opening
            # uses the topic's language.
            additional_context: nil,
            # Username whose saved style guides each opening.
            style_username: nil,
            # Tone for the opening lines.
            tone: nil,
            step: :hooks
          )
          end

          sig do
            override.returns(
              {
                step: Symbol,
                topic: String,
                count: Integer,
                additional_context: String,
                style_username: String,
                tone: String
              }
            )
          end
          def to_hash
          end
        end

        sig do
          override.returns(
            T::Array[XTwitterScraper::ComposeCreateParams::Body::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
