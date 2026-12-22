# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Resources
    # Webhook endpoint management and delivery
    class Webhooks
      # Create webhook
      sig do
        params(
          event_types: T::Array[XTwitterScraper::StreamEventType::OrSymbol],
          url: String,
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookCreateResponse)
      end
      def create(
        # Array of event types to subscribe to.
        event_types:,
        # HTTPS URL
        url:,
        request_options: {}
      )
      end

      # Update webhook
      sig do
        params(
          id: String,
          event_types: T::Array[XTwitterScraper::StreamEventType::OrSymbol],
          is_active: T::Boolean,
          url: String,
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Webhook)
      end
      def update(
        # Resource ID returned by the matching create or list endpoint.
        id,
        # Array of event types to subscribe to.
        event_types: nil,
        is_active: nil,
        url: nil,
        request_options: {}
      )
      end

      # List webhooks
      sig do
        params(
          cursor: String,
          limit: Integer,
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookListResponse)
      end
      def list(
        # Previous nextCursor. The after alias also works. Offset pagination is not
        # supported.
        cursor: nil,
        # Maximum items per page, from 1 to 10,000. Default 200. Pass nextCursor as cursor
        # for the next page.
        limit: nil,
        request_options: {}
      )
      end

      # Deactivate webhook
      sig do
        params(
          id: String,
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookDeactivateResponse)
      end
      def deactivate(
        # Resource ID returned by the matching create or list endpoint.
        id,
        request_options: {}
      )
      end

      # List webhook deliveries
      sig do
        params(
          id: String,
          cursor: String,
          limit: Integer,
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookListDeliveriesResponse)
      end
      def list_deliveries(
        # Resource ID returned by the matching create or list endpoint.
        id,
        # Previous nextCursor. The after alias also works. Offset pagination is not
        # supported.
        cursor: nil,
        # Maximum deliveries per page, from 1 to 10,000. Default 100. Pass nextCursor as
        # cursor for the next page.
        limit: nil,
        request_options: {}
      )
      end

      # Test and resume webhook endpoint
      sig do
        params(
          id: String,
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookResumeResponse)
      end
      def resume(
        # Resource ID returned by the matching create or list endpoint.
        id,
        request_options: {}
      )
      end

      # Test webhook endpoint
      sig do
        params(
          id: String,
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookTestResponse)
      end
      def test_(
        # Resource ID returned by the matching create or list endpoint.
        id,
        request_options: {}
      )
      end

      # Returns a t.me link to @XquikBot that connects a Telegram chat to the account's
      # monitor events. Opening it & pressing Start connects the chat, which then gets
      # each alert as a message. Alerts that wait together come as 1 digest. A busy chat
      # gets 5 quick messages, then 1 every 30 s. Only 1 message a minute rings. The
      # link works once, within 15 minutes. The chat appears in the webhook list with
      # the URL `telegram:<chat ID>`, with deliveries, retries & resume as any webhook.
      # In the chat, /stop pauses its alerts. It costs no credits.
      sig do
        params(
          event_types: T::Array[XTwitterScraper::Models::EventType::OrSymbol],
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookCreateTelegramLinkResponse)
      end
      def create_telegram_link(
        # Array of event types to subscribe to.
        event_types: nil,
        request_options: {}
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
      sig do
        params(
          id: String,
          from: T.any(String, Time),
          to: T.any(String, Time),
          status:
            XTwitterScraper::Models::WebhookReplayParams::Status::OrSymbol,
          event_types:
            T::Array[XTwitterScraper::Models::StreamEventType::OrSymbol],
          request_options: XTwitterScraper::RequestOptions::OrHash
        ).returns(XTwitterScraper::Models::WebhookReplayResponse)
      end
      def replay(
        # Resource ID returned by the matching create or list endpoint.
        id,
        from:,
        to:,
        status:,
        # Event types to deliver, from account, keyword & post monitors.
        event_types: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: XTwitterScraper::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
