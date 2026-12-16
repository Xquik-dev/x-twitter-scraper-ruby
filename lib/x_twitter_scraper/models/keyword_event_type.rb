# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    module KeywordEventType
      extend XTwitterScraper::Internal::Type::Enum

      TWEET_NEW = :"tweet.new"
      TWEET_QUOTE = :"tweet.quote"
      TWEET_REPLY = :"tweet.reply"
      TWEET_RETWEET = :"tweet.retweet"
      TWEET_MEDIA = :"tweet.media"
      TWEET_LINK = :"tweet.link"
      TWEET_POLL = :"tweet.poll"
      TWEET_MENTION = :"tweet.mention"
      TWEET_HASHTAG = :"tweet.hashtag"
      TWEET_LONGFORM = :"tweet.longform"

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
