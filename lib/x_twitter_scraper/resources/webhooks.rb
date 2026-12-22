# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Resources
    # Webhook endpoint management and delivery
    class Webhooks
      # Create webhook
      #
      # @overload create(event_types:, url:, request_options: {})
      #
      # @param event_types [Array<Symbol, XTwitterScraper::Models::StreamEventType>] Array of event types to subscribe to.
      #
      # @param url [String] HTTPS URL
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookCreateResponse]
      #
      # @see XTwitterScraper::Models::WebhookCreateParams
      def create(params)
        parsed, options = XTwitterScraper::WebhookCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "webhooks",
          body: parsed,
          model: XTwitterScraper::Models::WebhookCreateResponse,
          options: options
        )
      end

      # Update webhook
      #
      # @overload update(id, event_types: nil, is_active: nil, url: nil, request_options: {})
      #
      # @param id [String] Resource ID returned by the matching create or list endpoint.
      #
      # @param event_types [Array<Symbol, XTwitterScraper::Models::StreamEventType>] Array of event types to subscribe to.
      #
      # @param is_active [Boolean]
      #
      # @param url [String]
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::Webhook]
      #
      # @see XTwitterScraper::Models::WebhookUpdateParams
      def update(id, params = {})
        parsed, options = XTwitterScraper::WebhookUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["webhooks/%1$s", id],
          body: parsed,
          model: XTwitterScraper::Webhook,
          options: options
        )
      end

      # List webhooks
      #
      # @overload list(cursor: nil, limit: nil, request_options: {})
      #
      # @param cursor [String] Previous nextCursor. The after alias also works. Offset pagination is not suppor
      #
      # @param limit [Integer] Maximum items per page, from 1 to 10,000. Default 200. Pass nextCursor as cursor
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookListResponse]
      #
      # @see XTwitterScraper::Models::WebhookListParams
      def list(params = {})
        parsed, options = XTwitterScraper::WebhookListParams.dump_request(params)
        query = XTwitterScraper::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "webhooks",
          query: query,
          model: XTwitterScraper::Models::WebhookListResponse,
          options: options
        )
      end

      # Deactivate webhook
      #
      # @overload deactivate(id, request_options: {})
      #
      # @param id [String] Resource ID returned by the matching create or list endpoint.
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookDeactivateResponse]
      #
      # @see XTwitterScraper::Models::WebhookDeactivateParams
      def deactivate(id, params = {})
        @client.request(
          method: :delete,
          path: ["webhooks/%1$s", id],
          model: XTwitterScraper::Models::WebhookDeactivateResponse,
          options: params[:request_options]
        )
      end

      # List webhook deliveries
      #
      # @overload list_deliveries(id, cursor: nil, limit: nil, request_options: {})
      #
      # @param id [String] Resource ID returned by the matching create or list endpoint.
      #
      # @param cursor [String] Previous nextCursor. The after alias also works. Offset pagination is not suppor
      #
      # @param limit [Integer] Maximum deliveries per page, from 1 to 10,000. Default 100. Pass nextCursor as c
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookListDeliveriesResponse]
      #
      # @see XTwitterScraper::Models::WebhookListDeliveriesParams
      def list_deliveries(id, params = {})
        parsed, options = XTwitterScraper::WebhookListDeliveriesParams.dump_request(params)
        query = XTwitterScraper::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["webhooks/%1$s/deliveries", id],
          query: query,
          model: XTwitterScraper::Models::WebhookListDeliveriesResponse,
          options: options
        )
      end

      # Test and resume webhook endpoint
      #
      # @overload resume(id, request_options: {})
      #
      # @param id [String] Resource ID returned by the matching create or list endpoint.
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookResumeResponse]
      #
      # @see XTwitterScraper::Models::WebhookResumeParams
      def resume(id, params = {})
        @client.request(
          method: :post,
          path: ["webhooks/%1$s/resume", id],
          model: XTwitterScraper::Models::WebhookResumeResponse,
          options: params[:request_options]
        )
      end

      # Test webhook endpoint
      #
      # @overload test_(id, request_options: {})
      #
      # @param id [String] Resource ID returned by the matching create or list endpoint.
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookTestResponse]
      #
      # @see XTwitterScraper::Models::WebhookTestParams
      def test_(id, params = {})
        @client.request(
          method: :post,
          path: ["webhooks/%1$s/test", id],
          model: XTwitterScraper::Models::WebhookTestResponse,
          options: params[:request_options]
        )
      end

      # Returns a t.me link to @XquikBot that connects a Telegram chat to the account's
      # monitor events. Opening it & pressing Start connects the chat, which then gets
      # each alert as a message. Alerts that wait together come as 1 digest. A busy chat
      # gets 5 quick messages, then 1 every 30 s. Only 1 message a minute rings. The
      # link works once, within 15 minutes. The chat appears in the webhook list with
      # the URL `telegram:<chat ID>`, with deliveries, retries & resume as any webhook.
      # In the chat, /stop pauses its alerts. It costs no credits.
      #
      # @overload create_telegram_link(event_types: nil, request_options: {})
      #
      # @param event_types [Array<Symbol, XTwitterScraper::Models::EventType>] Array of event types to subscribe to.
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookCreateTelegramLinkResponse]
      #
      # @see XTwitterScraper::Models::WebhookCreateTelegramLinkParams
      def create_telegram_link(params = {})
        parsed, options = XTwitterScraper::Models::WebhookCreateTelegramLinkParams.dump_request(params)
        @client.request(
          method: :post,
          path: "webhooks/telegram",
          body: parsed,
          model: XTwitterScraper::Models::WebhookCreateTelegramLinkResponse,
          options: options
        )
      end

      # Replay events for an active signed HTTPS webhook. Choose a window within the
      # last 30 days. Xquik matches the original `occurredAt` time, including `from` and
      # excluding `to`. Choose `exhausted` for deliveries that ended without success.
      # Choose `delivered` for accepted deliveries or `all` for both. Omit `eventTypes`
      # to include every type. Pending deliveries and scheduled retries stay unchanged.
      # Replays use the same delivery ID and restart its attempt count. Xquik sends them
      # oldest first at the usual rate. The signed body includes `replay: true` and the
      # original `occurredAt`, even on retries. Check this marker before repeating an
      # action. Replay does not extend the event's 30 days.
      #
      # @overload replay(id, from:, to:, status:, event_types: nil, request_options: {})
      #
      # @param id [String] Resource ID returned by the matching create or list endpoint.
      #
      # @param from [String, Time]
      #
      # @param to [String, Time]
      #
      # @param status [Symbol, XTwitterScraper::Models::WebhookReplayParams::Status]
      #
      # @param event_types [Array<Symbol, XTwitterScraper::Models::StreamEventType>] Event types to deliver, from account, keyword & post monitors.
      #
      # @param request_options [XTwitterScraper::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [XTwitterScraper::Models::WebhookReplayResponse]
      #
      # @see XTwitterScraper::Models::WebhookReplayParams
      def replay(id, params)
        parsed, options = XTwitterScraper::Models::WebhookReplayParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["webhooks/%1$s/replay", id],
          body: parsed,
          model: XTwitterScraper::Models::WebhookReplayResponse,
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
