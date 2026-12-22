# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    # @see XTwitterScraper::Resources::Compose#create
    class ComposeCreateParams < XTwitterScraper::Internal::Type::BaseModel
      extend XTwitterScraper::Internal::Type::RequestParameters::Converter
      include XTwitterScraper::Internal::Type::RequestParameters

      # @!attribute body
      #
      #   @return [XTwitterScraper::Models::ComposeCreateParams::Body::ComposePrepareRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeScoreRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHumanizeRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeThreadRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHooksRequest]
      required :body, union: -> { XTwitterScraper::ComposeCreateParams::Body }

      # @!method initialize(body:, request_options: {})
      #   @param body [XTwitterScraper::Models::ComposeCreateParams::Body::ComposePrepareRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeScoreRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHumanizeRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeThreadRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHooksRequest]
      #   @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}]

      module Body
        extend XTwitterScraper::Internal::Type::Union

        discriminator :step

        variant :compose, -> { XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest }

        variant :generate, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeGenerateRequest }

        variant :refine, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest }

        variant :score, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeScoreRequest }

        variant :reply, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeTargetTextRequest }

        variant :reply, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeTargetIdRequest }

        variant :quote, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeTargetTextRequest }

        variant :quote, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeTargetIdRequest }

        variant :humanize, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeHumanizeRequest }

        variant :thread, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeThreadRequest }

        variant :hooks, -> { XTwitterScraper::ComposeCreateParams::Body::ComposeHooksRequest }

        class ComposePrepareRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute step
          #
          #   @return [Symbol, :compose]
          required :step, const: :compose

          # @!attribute topic
          #   Subject for the post.
          #
          #   @return [String]
          required :topic, String

          # @!attribute goal
          #   Editorial goal used to order the rules and questions.
          #
          #   @return [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposePrepareRequest::Goal, nil]
          optional :goal, enum: -> { XTwitterScraper::ComposeCreateParams::Body::ComposePrepareRequest::Goal }

          # @!attribute style_username
          #   Username from a style analysis saved to this account.
          #
          #   @return [String, nil]
          optional :style_username, String, api_name: :styleUsername

          # @!attribute candidate_count
          #   Maximum number of drafts to return. You may receive fewer, since drafts that
          #   fail a check are left out.
          #
          #   @return [Integer, nil]
          optional :candidate_count, Integer, api_name: :candidateCount

          # @!attribute generate
          #   Set to true with compose to request drafts. The generate step always requests
          #   drafts. Costs 1 credit if any draft passes, or 0 if all fail.
          #
          #   @return [Boolean, nil]
          optional :generate, XTwitterScraper::Internal::Type::Boolean

          # @!method initialize(topic:, goal: nil, style_username: nil, candidate_count: nil, generate: nil, step: :compose)
          #   @param topic [String] Subject for the post.
          #
          #   @param goal [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposePrepareRequest::Goal] Editorial goal used to order the rules and questions.
          #
          #   @param style_username [String] Username from a style analysis saved to this account.
          #
          #   @param candidate_count [Integer] Maximum number of drafts to return. You may receive fewer, since drafts that fail a check are left out.
          #
          #   @param generate [Boolean] Set to true with compose to request drafts. The generate step always requests drafts. Costs 1 credit if any draft passes, or 0 if all fail.
          #
          #   @param step [Symbol, :compose]

          # Editorial goal used to order the rules and questions.
          #
          # @see XTwitterScraper::Models::ComposeCreateParams::Body::ComposePrepareRequest#goal
          module Goal
            extend XTwitterScraper::Internal::Type::Enum

            ENGAGEMENT = :engagement
            FOLLOWERS = :followers
            AUTHORITY = :authority
            CONVERSATION = :conversation

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ComposeRefineRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute goal
          #   Editorial goal for the guidance.
          #
          #   @return [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest::Goal]
          required :goal, enum: -> { XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::Goal }

          # @!attribute step
          #
          #   @return [Symbol, :refine]
          required :step, const: :refine

          # @!attribute tone
          #   Requested writing tone.
          #
          #   @return [String]
          required :tone, String

          # @!attribute topic
          #   Subject for the post.
          #
          #   @return [String]
          required :topic, String

          # @!attribute additional_context
          #   Audience, constraints, sources, or other writing context.
          #
          #   @return [String, nil]
          optional :additional_context, String, api_name: :additionalContext

          # @!attribute call_to_action
          #   Specific action the draft should request.
          #
          #   @return [String, nil]
          optional :call_to_action, String, api_name: :callToAction

          # @!attribute media_type
          #   Planned media type.
          #
          #   @return [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest::MediaType, nil]
          optional :media_type,
                   enum: -> { XTwitterScraper::ComposeCreateParams::Body::ComposeRefineRequest::MediaType },
                   api_name: :mediaType

          # @!attribute candidate_count
          #   Maximum number of drafts to return when you generate a revision. You receive
          #   only the drafts that pass every check.
          #
          #   @return [Integer, nil]
          optional :candidate_count, Integer, api_name: :candidateCount

          # @!attribute generate
          #   Set to true to generate drafts from the revised plan. Leave it false for free
          #   guidance.
          #
          #   @return [Boolean, nil]
          optional :generate, XTwitterScraper::Internal::Type::Boolean

          # @!method initialize(goal:, tone:, topic:, additional_context: nil, call_to_action: nil, media_type: nil, candidate_count: nil, generate: nil, step: :refine)
          #   @param goal [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest::Goal] Editorial goal for the guidance.
          #
          #   @param tone [String] Requested writing tone.
          #
          #   @param topic [String] Subject for the post.
          #
          #   @param additional_context [String] Audience, constraints, sources, or other writing context.
          #
          #   @param call_to_action [String] Specific action the draft should request.
          #
          #   @param media_type [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest::MediaType] Planned media type.
          #
          #   @param candidate_count [Integer] Maximum number of drafts to return when you generate a revision. You receive only the drafts that pass every check.
          #
          #   @param generate [Boolean] Set to true to generate drafts from the revised plan. Leave it false for free guidance.
          #
          #   @param step [Symbol, :refine]

          # Editorial goal for the guidance.
          #
          # @see XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest#goal
          module Goal
            extend XTwitterScraper::Internal::Type::Enum

            ENGAGEMENT = :engagement
            FOLLOWERS = :followers
            AUTHORITY = :authority
            CONVERSATION = :conversation

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Planned media type.
          #
          # @see XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest#media_type
          module MediaType
            extend XTwitterScraper::Internal::Type::Enum

            PHOTO = :photo
            VIDEO = :video
            NONE = :none

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ComposeScoreRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute draft
          #   Full post text for deterministic editorial checks.
          #
          #   @return [String]
          required :draft, String

          # @!attribute step
          #
          #   @return [Symbol, :score]
          required :step, const: :score

          # @!attribute has_link
          #   @deprecated Ignored. Remove this field.
          #
          #   Accepted for backward compatibility. No guidance uses it.
          #
          #   @return [Boolean, nil]
          optional :has_link, XTwitterScraper::Internal::Type::Boolean, api_name: :hasLink

          # @!attribute has_media
          #   @deprecated Ignored. Remove this field.
          #
          #   Accepted for backward compatibility. Text checks ignore this field.
          #
          #   @return [Boolean, nil]
          optional :has_media, XTwitterScraper::Internal::Type::Boolean, api_name: :hasMedia

          # @!method initialize(draft:, has_link: nil, has_media: nil, step: :score)
          #   @param draft [String] Full post text for deterministic editorial checks.
          #
          #   @param has_link [Boolean] Accepted for backward compatibility. No guidance uses it.
          #
          #   @param has_media [Boolean] Accepted for backward compatibility. Text checks ignore this field.
          #
          #   @param step [Symbol, :score]
        end

        class ComposeGenerateRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute topic
          #   Subject for the post.
          #
          #   @return [String]
          required :topic, String

          # @!attribute candidate_count
          #   Maximum number of drafts to return. You may receive fewer, since drafts that
          #   fail a check are left out.
          #
          #   @return [Integer, nil]
          optional :candidate_count, Integer, api_name: :candidateCount

          # @!attribute goal
          #   User goal used for 1 follow-up question.
          #
          #   @return [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal, nil]
          optional :goal, enum: -> { XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal }

          # @!attribute style_username
          #   Username from a style analysis saved to this account.
          #
          #   @return [String, nil]
          optional :style_username, String, api_name: :styleUsername

          # @!attribute step
          #
          #   @return [Symbol, :generate]
          required :step, const: :generate

          # @!method initialize(topic:, candidate_count: nil, goal: nil, style_username: nil, step: :generate)
          #   Generate drafts from a topic.
          #
          #   @param topic [String] Subject for the post.
          #
          #   @param candidate_count [Integer] Maximum number of drafts to return. You may receive fewer, since drafts that fail a check are left out.
          #
          #   @param goal [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest::Goal] User goal used for 1 follow-up question.
          #
          #   @param style_username [String] Username from a style analysis saved to this account.
          #
          #   @param step [Symbol, :generate]

          # User goal used for 1 follow-up question.
          module Goal
            extend XTwitterScraper::Internal::Type::Enum

            ENGAGEMENT = :engagement
            FOLLOWERS = :followers
            AUTHORITY = :authority
            CONVERSATION = :conversation

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ComposeTargetTextRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute step
          #
          #   @return [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step]
          required :step, enum: -> { XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step }

          # @!attribute target_text
          #   Text of the post to answer or quote. Omit tweetId.
          #
          #   @return [String]
          required :target_text, String, api_name: :targetText

          # @!attribute additional_context
          #   Add facts or a language note like "Write in Spanish". By default, the reply or
          #   quote uses the post's language.
          #
          #   @return [String, nil]
          optional :additional_context, String, api_name: :additionalContext

          # @!attribute style_username
          #   Writing style saved to your account.
          #
          #   @return [String, nil]
          optional :style_username, String, api_name: :styleUsername

          # @!attribute tone
          #   Requested tone.
          #
          #   @return [String, nil]
          optional :tone, String

          # @!method initialize(step:, target_text:, additional_context: nil, style_username: nil, tone: nil)
          #   Draft a reply or quote from the text of a post.
          #
          #   @param step [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest::Step]
          #
          #   @param target_text [String] Text of the post to answer or quote. Omit tweetId.
          #
          #   @param additional_context [String] Add facts or a language note like "Write in Spanish". By default, the reply or quote uses the post's language.
          #
          #   @param style_username [String] Writing style saved to your account.
          #
          #   @param tone [String] Requested tone.

          module Step
            extend XTwitterScraper::Internal::Type::Enum

            REPLY = :reply
            QUOTE = :quote

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ComposeTargetIdRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute step
          #
          #   @return [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step]
          required :step, enum: -> { XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step }

          # @!attribute tweet_id
          #   ID of a post in your gallery or monitor events. Omit targetText. For other
          #   posts, send only the text in targetText.
          #
          #   @return [String]
          required :tweet_id, String, api_name: :tweetId

          # @!attribute additional_context
          #   Add context or a language note like "Write in Spanish". By default, the reply or
          #   quote uses the saved post's language.
          #
          #   @return [String, nil]
          optional :additional_context, String, api_name: :additionalContext

          # @!attribute style_username
          #   Username whose saved style guides your response.
          #
          #   @return [String, nil]
          optional :style_username, String, api_name: :styleUsername

          # @!attribute tone
          #   How the reply or quote should sound.
          #
          #   @return [String, nil]
          optional :tone, String

          # @!method initialize(step:, tweet_id:, additional_context: nil, style_username: nil, tone: nil)
          #   Reply to or quote a post from your gallery or monitor events.
          #
          #   @param step [Symbol, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest::Step]
          #
          #   @param tweet_id [String] ID of a post in your gallery or monitor events. Omit targetText. For other posts, send only the text in targetText.
          #
          #   @param additional_context [String] Add context or a language note like "Write in Spanish". By default, the reply or quote uses the saved post's language.
          #
          #   @param style_username [String] Username whose saved style guides your response.
          #
          #   @param tone [String] How the reply or quote should sound.

          module Step
            extend XTwitterScraper::Internal::Type::Enum

            REPLY = :reply
            QUOTE = :quote

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ComposeHumanizeRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute step
          #
          #   @return [Symbol, :humanize]
          required :step, const: :humanize

          # @!attribute draft
          #   Draft to rewrite without changing its facts.
          #
          #   @return [String]
          required :draft, String

          # @!attribute additional_context
          #   List details to keep or add a note like "Write in Spanish". By default, the
          #   rewrite keeps the original draft's language.
          #
          #   @return [String, nil]
          optional :additional_context, String, api_name: :additionalContext

          # @!attribute style_username
          #   Username whose saved style guides the rewrite.
          #
          #   @return [String, nil]
          optional :style_username, String, api_name: :styleUsername

          # @!attribute tone
          #   Tone to use for the revised draft.
          #
          #   @return [String, nil]
          optional :tone, String

          # @!method initialize(draft:, additional_context: nil, style_username: nil, tone: nil, step: :humanize)
          #   Rewrite a draft and compare its scores before and after.
          #
          #   @param draft [String] Draft to rewrite without changing its facts.
          #
          #   @param additional_context [String] List details to keep or add a note like "Write in Spanish". By default, the rewrite keeps the original draft's language.
          #
          #   @param style_username [String] Username whose saved style guides the rewrite.
          #
          #   @param tone [String] Tone to use for the revised draft.
          #
          #   @param step [Symbol, :humanize]
        end

        class ComposeThreadRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute step
          #
          #   @return [Symbol, :thread]
          required :step, const: :thread

          # @!attribute topic
          #   Subject and facts for an ordered thread.
          #
          #   @return [String]
          required :topic, String

          # @!attribute count
          #   Number of posts in the thread. The default is 3.
          #
          #   @return [Integer, nil]
          optional :count, Integer

          # @!attribute additional_context
          #   Add facts or a language note like "Write in Spanish". By default, every post
          #   uses the topic's language.
          #
          #   @return [String, nil]
          optional :additional_context, String, api_name: :additionalContext

          # @!attribute style_username
          #   Username whose saved style applies to the whole thread.
          #
          #   @return [String, nil]
          optional :style_username, String, api_name: :styleUsername

          # @!attribute tone
          #   Tone to maintain across the posts.
          #
          #   @return [String, nil]
          optional :tone, String

          # @!method initialize(topic:, count: nil, additional_context: nil, style_username: nil, tone: nil, step: :thread)
          #   Turn a topic into a sequence of connected posts.
          #
          #   @param topic [String] Subject and facts for an ordered thread.
          #
          #   @param count [Integer] Number of posts in the thread. The default is 3.
          #
          #   @param additional_context [String] Add facts or a language note like "Write in Spanish". By default, every post uses the topic's language.
          #
          #   @param style_username [String] Username whose saved style applies to the whole thread.
          #
          #   @param tone [String] Tone to maintain across the posts.
          #
          #   @param step [Symbol, :thread]
        end

        class ComposeHooksRequest < XTwitterScraper::Internal::Type::BaseModel
          # @!attribute step
          #
          #   @return [Symbol, :hooks]
          required :step, const: :hooks

          # @!attribute topic
          #   Topic, trend or post for distinct openings.
          #
          #   @return [String]
          required :topic, String

          # @!attribute count
          #   Number of distinct openings. The default is 3.
          #
          #   @return [Integer, nil]
          optional :count, Integer

          # @!attribute additional_context
          #   Add angles or a language note like "Write in Spanish". By default, every opening
          #   uses the topic's language.
          #
          #   @return [String, nil]
          optional :additional_context, String, api_name: :additionalContext

          # @!attribute style_username
          #   Username whose saved style guides each opening.
          #
          #   @return [String, nil]
          optional :style_username, String, api_name: :styleUsername

          # @!attribute tone
          #   Tone for the opening lines.
          #
          #   @return [String, nil]
          optional :tone, String

          # @!method initialize(topic:, count: nil, additional_context: nil, style_username: nil, tone: nil, step: :hooks)
          #   Write several opening lines for the same topic.
          #
          #   @param topic [String] Topic, trend or post for distinct openings.
          #
          #   @param count [Integer] Number of distinct openings. The default is 3.
          #
          #   @param additional_context [String] Add angles or a language note like "Write in Spanish". By default, every opening uses the topic's language.
          #
          #   @param style_username [String] Username whose saved style guides each opening.
          #
          #   @param tone [String] Tone for the opening lines.
          #
          #   @param step [Symbol, :hooks]
        end

        # @!method self.variants
        #   @return [Array(XTwitterScraper::Models::ComposeCreateParams::Body::ComposePrepareRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeRefineRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeScoreRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeGenerateRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetTextRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeTargetIdRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHumanizeRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeThreadRequest, XTwitterScraper::Models::ComposeCreateParams::Body::ComposeHooksRequest)]
      end
    end
  end
end
