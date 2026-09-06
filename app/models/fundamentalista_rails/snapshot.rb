# frozen_string_literal: true

module FundamentalistaRails
  # The ratios, valuation and scores of a Holding on one day, so the
  # history of a company's valuation accumulates as you look at it.
  class Snapshot < ApplicationRecord
    belongs_to :holding

    attribute :figures, :json

    validates :taken_on, :figures, presence: true

    # Returns a figure by path, such as +:valuation, :pe+.
    def dig(*path)
      figures.dig(*path.map(&:to_s))
    end
  end
end
