# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    module Monitors
      class KeywordRetrieveResponse < XTwitterScraper::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              XTwitterScraper::Models::Monitors::KeywordRetrieveResponse,
              XTwitterScraper::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        # Array of event types to subscribe to.
        sig { returns(T::Array[XTwitterScraper::KeywordEventType::TaggedSymbol]) }
        attr_accessor :event_types

        sig { returns(T::Boolean) }
        attr_accessor :is_active

        # Next hourly credit charge time for this keyword query monitor.
        sig { returns(Time) }
        attr_accessor :next_billing_at

        sig { returns(String) }
        attr_accessor :query

        # Customer-set label of the keyword monitor, when set.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # When Xquik paused this keyword monitor.
        sig { returns(T.nilable(Time)) }
        attr_reader :paused_at

        sig { params(paused_at: Time).void }
        attr_writer :paused_at

        # Why Xquik paused this keyword monitor. The balance could not pay an hour, so add
        # credits & resume. Absent when the monitor is active or you paused it yourself.
        sig do
          returns(
            T.nilable(
              XTwitterScraper::Monitors::KeywordRetrieveResponse::PausedReason::TaggedSymbol
            )
          )
        end
        attr_reader :paused_reason

        sig do
          params(
            paused_reason:
              XTwitterScraper::Monitors::KeywordRetrieveResponse::PausedReason::OrSymbol
          ).void
        end
        attr_writer :paused_reason

        # Keyword monitor that tracks matching public X activity.
        sig do
          params(
            id: String,
            created_at: Time,
            event_types: T::Array[XTwitterScraper::KeywordEventType::OrSymbol],
            is_active: T::Boolean,
            next_billing_at: Time,
            query: String,
            name: String,
            paused_at: Time,
            paused_reason:
              XTwitterScraper::Monitors::KeywordRetrieveResponse::PausedReason::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          created_at:,
          # Array of event types to subscribe to.
          event_types:,
          is_active:,
          # Next hourly credit charge time for this keyword query monitor.
          next_billing_at:,
          query:,
          # Customer-set label of the keyword monitor, when set.
          name: nil,
          # When Xquik paused this keyword monitor.
          paused_at: nil,
          # Why Xquik paused this keyword monitor. The balance could not pay an hour, so add
          # credits & resume. Absent when the monitor is active or you paused it yourself.
          paused_reason: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              event_types: T::Array[XTwitterScraper::KeywordEventType::TaggedSymbol],
              is_active: T::Boolean,
              next_billing_at: Time,
              query: String,
              name: String,
              paused_at: Time,
              paused_reason:
                XTwitterScraper::Monitors::KeywordRetrieveResponse::PausedReason::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # Why Xquik paused this keyword monitor. The balance could not pay an hour, so add
        # credits & resume. Absent when the monitor is active or you paused it yourself.
        module PausedReason
          extend XTwitterScraper::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                XTwitterScraper::Monitors::KeywordRetrieveResponse::PausedReason
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          INSUFFICIENT_CREDITS =
            T.let(
              :insufficient_credits,
              XTwitterScraper::Monitors::KeywordRetrieveResponse::PausedReason::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                XTwitterScraper::Monitors::KeywordRetrieveResponse::PausedReason::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
