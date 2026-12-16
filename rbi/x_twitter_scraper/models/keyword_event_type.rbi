# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# typed: strong

module XTwitterScraper
  module Models
    module KeywordEventType
      extend XTwitterScraper::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, XTwitterScraper::Models::KeywordEventType) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      TWEET_NEW =
        T.let(
          :"tweet.new",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_QUOTE =
        T.let(
          :"tweet.quote",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_REPLY =
        T.let(
          :"tweet.reply",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_RETWEET =
        T.let(
          :"tweet.retweet",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_MEDIA =
        T.let(
          :"tweet.media",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_LINK =
        T.let(
          :"tweet.link",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_POLL =
        T.let(
          :"tweet.poll",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_MENTION =
        T.let(
          :"tweet.mention",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_HASHTAG =
        T.let(
          :"tweet.hashtag",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )
      TWEET_LONGFORM =
        T.let(
          :"tweet.longform",
          XTwitterScraper::Models::KeywordEventType::TaggedSymbol
        )

      sig do
        override.returns(
          T::Array[XTwitterScraper::Models::KeywordEventType::TaggedSymbol]
        )
      end
      def self.values
      end
    end
  end
end
