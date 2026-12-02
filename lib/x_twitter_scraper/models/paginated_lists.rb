# SPDX-FileCopyrightText: 2026 Xquik contributors
#
# SPDX-License-Identifier: Apache-2.0

# frozen_string_literal: true

module XTwitterScraper
  module Models
    class PaginatedLists < XTwitterScraper::Internal::Type::BaseModel
      # @!attribute lists
      #
      #   @return [Array<XTwitterScraper::Models::XList>]
      required :lists, -> { XTwitterScraper::Internal::Type::ArrayOf[XTwitterScraper::Models::XList] }

      # @!attribute has_next_page
      #
      #   @return [Boolean]
      required :has_next_page, XTwitterScraper::Internal::Type::Boolean

      # @!attribute next_cursor
      #   Cursor for the next page. Send it unchanged. Each next page arrives fast.
      #
      #   @return [String]
      required :next_cursor, String

      # @!attribute next_step
      #   What to do next. Only a page with more pages has it, and a final page leaves it
      #   out.
      #
      #   @return [String, nil]
      optional :next_step, String

      # @!method initialize(lists:, has_next_page:, next_cursor:, next_step: nil)
      #   1 page of public X Lists. Follow next_cursor while the response reports more
      #   pages. Each returned List costs 1 credit.
      #
      #   @param lists [Array<XTwitterScraper::Models::XList>]
      #
      #   @param has_next_page [Boolean]
      #
      #   @param next_cursor [String] Cursor for the next page. Send it unchanged. Each next page arrives fast.
      #
      #   @param next_step [String] What to do next. Only a page with more pages has it, and a final page leaves it out.
    end
  end
end
