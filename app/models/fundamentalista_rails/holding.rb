# frozen_string_literal: true

module FundamentalistaRails
  # One company on a Watchlist, with the price used for its valuation and
  # the Snapshots taken of it over time.
  class Holding < ApplicationRecord
    belongs_to :watchlist
    has_many :snapshots, -> { order(taken_on: :desc) }, dependent: :destroy, inverse_of: :holding

    validates :ticker, presence: true, uniqueness: { scope: :watchlist_id }

    before_validation { self.ticker = ticker.to_s.upcase.tr('.', '-') }

    # The Company behind the ticker, through the default provider.
    def company
      @company ||= Fundamentalista.company(ticker)
    end

    # Takes a Snapshot of the latest annual period at the holding's price.
    def snapshot!
      valuation = company.valuation(price: price)
      snapshots.create!(taken_on: Date.current, price: price,
                        figures: { ratios: valuation.period.ratios.as_json, valuation: valuation.as_json,
                                   scores: { piotroski: valuation.period.piotroski.score, altman_z: valuation.altman_z.as_json,
                                             beneish: valuation.period.beneish.score&.to_f } })
    end
  end
end
