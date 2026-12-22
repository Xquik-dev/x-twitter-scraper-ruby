# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

require_relative "test_helper"

class XTwitterScraper::Test::ComposeWireTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  COMPOSE = "http://localhost/compose"
  BODY = XTwitterScraper::ComposeCreateParams::Body
  RESULT = XTwitterScraper::Models::ComposeCreateResponse
  STYLE = {additional_context: "Write in Spanish", style_username: "example_user", tone: "dry"}.freeze
  STYLE_WIRE = {"additionalContext" => "Write in Spanish", "styleUsername" => "example_user", "tone" => "dry"}.freeze
  STEPS = [
    [
      BODY::ComposePrepareRequest,
      {step: :compose, topic: "Query plans", style_username: "example_user", generate: true, candidate_count: 2},
      {
        "step" => "compose",
        "topic" => "Query plans",
        "styleUsername" => "example_user",
        "generate" => true,
        "candidateCount" => 2
      }
    ],
    [
      BODY::ComposeGenerateRequest,
      {step: :generate, topic: "Query plans", goal: :authority, candidate_count: 8},
      {"step" => "generate", "topic" => "Query plans", "goal" => "authority", "candidateCount" => 8}
    ],
    [
      BODY::ComposeRefineRequest,
      {
        step: :refine,
        topic: "Query plans",
        goal: :authority,
        tone: "dry",
        media_type: :photo,
        call_to_action: "Reply",
        generate: true,
        candidate_count: 1
      },
      {
        "step" => "refine",
        "topic" => "Query plans",
        "goal" => "authority",
        "tone" => "dry",
        "mediaType" => "photo",
        "callToAction" => "Reply",
        "generate" => true,
        "candidateCount" => 1
      }
    ],
    [
      BODY::ComposeScoreRequest,
      {step: :score, draft: "gm", has_link: false},
      {"step" => "score", "draft" => "gm", "hasLink" => false}
    ],
    *[:reply, :quote].flat_map do |step|
      [
        [
          BODY::ComposeTargetTextRequest,
          {step: step, target_text: "How do you find a slow query?", **STYLE},
          {"step" => step.to_s, "targetText" => "How do you find a slow query?", **STYLE_WIRE}
        ],
        [
          BODY::ComposeTargetIdRequest,
          {step: step, tweet_id: "1900000000000000000", **STYLE},
          {"step" => step.to_s, "tweetId" => "1900000000000000000", **STYLE_WIRE}
        ]
      ]
    end,
    [
      BODY::ComposeHumanizeRequest,
      {step: :humanize, draft: "The query spent its time on a sort.", **STYLE},
      {"step" => "humanize", "draft" => "The query spent its time on a sort.", **STYLE_WIRE}
    ],
    [
      BODY::ComposeThreadRequest,
      {step: :thread, topic: "Query plans", count: 2, **STYLE},
      {"step" => "thread", "topic" => "Query plans", "count" => 2, **STYLE_WIRE}
    ],
    [
      BODY::ComposeHooksRequest,
      {step: :hooks, topic: "Slow queries", count: 5, **STYLE},
      {"step" => "hooks", "topic" => "Slow queries", "count" => 5, **STYLE_WIRE}
    ]
  ].freeze
  SCORES = {deberta: 71, modernbert: 66.5, roberta: 80}.freeze
  DRAFT = {
    text: "Check the row counts first. The plan usually lies there.",
    rank: 1,
    humanScore: 72.5,
    detectorScores: SCORES,
    voiceGate: {passed: true, score: 93, violations: []}
  }.freeze
  GUIDANCE = {
    contentRules: [{rule: "Name one fact."}],
    engagementMultipliers: [],
    engagementVelocity: "Not published.",
    followUpQuestions: ["Who reads this?"],
    intentUrl: "https://x.com/intent/tweet?text=Query%20plans",
    nextStep: "Answer the question, then refine.",
    radarRecommendations: [],
    scorerWeights: [],
    source: "Public repository",
    topPenalties: []
  }.freeze
  REFINED = {
    compositionGuidance: ["Keep it short."],
    examplePatterns: [],
    intentUrl: "https://x.com/intent/tweet?text=Query%20plans",
    nextStep: "Write the draft, then score it."
  }.freeze
  NO_DRAFTS = {generated: false, creditsCharged: 0, drafts: [], fallbackReason: "all_candidates_rejected"}.freeze

  def before_all
    super
    WebMock.enable!
  end

  def teardown
    WebMock.reset!
    super
  end

  def client
    XTwitterScraper::Client.new(base_url: "http://localhost", api_key: "My API Key", max_retries: 0)
  end

  def sent(body)
    request = nil
    stub_request(:post, COMPOSE).with { request = _1 }.to_return_json(body: GUIDANCE)
    client.compose.create(body: body)
    JSON.parse(request.body)
  end

  def answer(payload, body = {step: :hooks, topic: "Slow queries"})
    stub_request(:post, COMPOSE).to_return_json(body: payload)
    client.compose.create(body: body)
  end

  def test_a_hash_body_sends_each_step_under_its_api_names
    STEPS.each { |_, body, wire| assert_equal(wire, sent(body)) }
  end

  def test_a_hash_body_with_string_keys_or_api_names_sends_the_same_request
    STEPS.each do |_, body, wire|
      assert_equal(wire, sent(body.transform_keys(&:to_s)))
      assert_equal(wire, sent(wire.transform_keys(&:to_sym)))
    end
  end

  def test_a_request_model_sends_each_step_under_its_api_names
    STEPS.each { |model, body, wire| assert_equal(wire, sent(model.new(body))) }
  end

  def test_params_read_a_hash_body_as_the_model_of_its_step
    STEPS.each do |model, body, _|
      assert_instance_of(model, XTwitterScraper::ComposeCreateParams.new(body: body).body)
    end
  end

  def test_a_request_model_of_1_step_names_that_step_by_default
    models = [
      BODY::ComposePrepareRequest.new(topic: "a"),
      BODY::ComposeGenerateRequest.new(topic: "a"),
      BODY::ComposeRefineRequest.new(topic: "a", goal: :authority, tone: "dry"),
      BODY::ComposeScoreRequest.new(draft: "a"),
      BODY::ComposeHumanizeRequest.new(draft: "a"),
      BODY::ComposeThreadRequest.new(topic: "a"),
      BODY::ComposeHooksRequest.new(topic: "a")
    ]

    assert_equal(%w[compose generate refine score humanize thread hooks], models.map { sent(_1).fetch("step") })
  end

  def test_a_body_with_an_unknown_step_passes_through
    assert_equal({"step" => "later", "topic" => "a"}, sent({step: :later, topic: "a"}))
  end

  def test_a_writing_step_reads_its_drafts_and_the_scores_before_the_rewrite
    result = answer(
      {
        step: "humanize",
        generated: true,
        creditsCharged: 1,
        before: {humanScore: 21, detectorScores: {deberta: 20, modernbert: 25, roberta: 18}},
        drafts: [DRAFT]
      },
      {step: :humanize, draft: "The query spent its time on a sort."}
    )
    draft = result.drafts.first

    assert_instance_of(RESULT::ComposeWritingResult, result)
    assert_equal([:humanize, true, 1, nil], [result.step, result.generated, result.credits_charged, result.fallback_reason])
    assert_in_delta(21.0, result.before.human_score)
    assert_in_delta(25.0, result.before.detector_scores.modernbert)
    assert_instance_of(RESULT::ComposeVerifiedDraft, draft)
    assert_equal([DRAFT.fetch(:text), 72.5, 1], [draft.text, draft.human_score, draft[:rank]])
    assert_equal({deberta: 71.0, modernbert: 66.5, roberta: 80.0}, draft.detector_scores.to_h)
    assert_equal([true, 93.0], [draft.voice_gate.passed, draft.voice_gate.score])
  end

  def test_a_writing_step_without_drafts_names_why
    result = answer({step: "reply", **NO_DRAFTS}, {step: :reply, tweet_id: "1"})

    assert_instance_of(RESULT::ComposeWritingResult, result)
    assert_equal(
      [:reply, false, 0, [], nil, :all_candidates_rejected],
      [
        result.step,
        result.generated,
        result.credits_charged,
        result.drafts,
        result.before,
        result.fallback_reason
      ]
    )
  end

  def test_generation_reads_its_drafts
    result = answer(
      {generated: true, creditsCharged: 1, drafts: [DRAFT, DRAFT], nextStep: "Pick a draft.", model: "x"},
      {step: :generate, topic: "Query plans"}
    )

    assert_instance_of(RESULT::ComposeGenerationResult, result)
    assert_equal([true, 1, 2, "Pick a draft.", nil], [result.generated, result.credits_charged, result.drafts.length, result.next_step, result.fallback_reason])
    assert_equal(DRAFT.fetch(:text), result.drafts.last.text)
  end

  def test_generation_without_drafts_stays_a_generation_result_beside_its_free_guidance
    [GUIDANCE, REFINED].each do |guidance|
      result = answer({**guidance, **NO_DRAFTS}, {step: :generate, topic: "Query plans"})

      assert_instance_of(RESULT::ComposeGenerationResult, result)
      assert_equal([false, [], "all_candidates_rejected"], [result.generated, result.drafts, result.fallback_reason])
      assert_equal(guidance.fetch(:nextStep), result.next_step)
      assert_equal(guidance.fetch(:intentUrl), result[:intentUrl])
    end
  end

  def test_guidance_and_scores_keep_their_result_models
    score = {
      checklist: [{factor: "Draft contains text", passed: true}],
      nextStep: "Publish it.",
      passed: true,
      passedCount: 1,
      topSuggestion: "None.",
      totalChecks: 1
    }

    assert_instance_of(RESULT::ComposePrepareResult, answer(GUIDANCE))
    assert_instance_of(RESULT::ComposeRefineResult, answer(REFINED))
    assert_instance_of(RESULT::ComposeScoreResult, answer(score))
  end
end
