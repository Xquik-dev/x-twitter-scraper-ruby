# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    class WebhookReplayParams < XTwitterScraper::Internal::Type::BaseModel
      extend XTwitterScraper::Internal::Type::RequestParameters::Converter
      include XTwitterScraper::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            XTwitterScraper::Models::WebhookReplayParams,
            XTwitterScraper::Internal::AnyHash
          )
        end

      # Resource ID returned by the matching create or list endpoint.
      sig { returns(String) }
      attr_accessor :id

      sig do
        returns(XTwitterScraper::Models::WebhookReplayParams::From::Variants)
      end
      attr_reader :from

      sig { params(from: T.any(String, Time)).void }
      attr_writer :from

      sig do
        returns(XTwitterScraper::Models::WebhookReplayParams::To::Variants)
      end
      attr_reader :to

      sig { params(to: T.any(String, Time)).void }
      attr_writer :to

      sig do
        returns(
          XTwitterScraper::Models::WebhookReplayParams::Status::TaggedSymbol
        )
      end
      attr_reader :status

      sig do
        params(
          status: XTwitterScraper::Models::WebhookReplayParams::Status::OrSymbol
        ).void
      end
      attr_writer :status

      # Event types to deliver, from account, keyword & post monitors.
      sig do
        returns(
          T.nilable(
            T::Array[XTwitterScraper::Models::StreamEventType::TaggedSymbol]
          )
        )
      end
      attr_reader :event_types

      sig do
        params(
          event_types:
            T::Array[XTwitterScraper::Models::StreamEventType::OrSymbol]
        ).void
      end
      attr_writer :event_types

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
        ).returns(T.attached_class)
      end
      def self.new(
        # Resource ID returned by the matching create or list endpoint.
        id:,
        from:,
        to:,
        status:,
        # Event types to deliver, from account, keyword & post monitors.
        event_types: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            from: XTwitterScraper::Models::WebhookReplayParams::From::Variants,
            to: XTwitterScraper::Models::WebhookReplayParams::To::Variants,
            status:
              XTwitterScraper::Models::WebhookReplayParams::Status::TaggedSymbol,
            event_types:
              T::Array[XTwitterScraper::Models::StreamEventType::TaggedSymbol],
            request_options: XTwitterScraper::RequestOptions
          }
        )
      end
      def to_hash
      end

      module From
        extend XTwitterScraper::Internal::Type::Union

        Variants = T.type_alias { T.any(String, Time) }

        sig do
          override.returns(
            T::Array[
              XTwitterScraper::Models::WebhookReplayParams::From::Variants
            ]
          )
        end
        def self.variants
        end
      end

      module To
        extend XTwitterScraper::Internal::Type::Union

        Variants = T.type_alias { T.any(String, Time) }

        sig do
          override.returns(
            T::Array[XTwitterScraper::Models::WebhookReplayParams::To::Variants]
          )
        end
        def self.variants
        end
      end

      module Status
        extend XTwitterScraper::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, XTwitterScraper::Models::WebhookReplayParams::Status)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        EXHAUSTED =
          T.let(
            :exhausted,
            XTwitterScraper::Models::WebhookReplayParams::Status::TaggedSymbol
          )
        DELIVERED =
          T.let(
            :delivered,
            XTwitterScraper::Models::WebhookReplayParams::Status::TaggedSymbol
          )
        ALL =
          T.let(
            :all,
            XTwitterScraper::Models::WebhookReplayParams::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              XTwitterScraper::Models::WebhookReplayParams::Status::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
