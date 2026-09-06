# frozen_string_literal: true

module FundamentalistaRails
  # Peers side by side, ranked by the magic formula.
  class ComparisonsController < ApplicationController
    METRICS = %i[pe fcf_yield ebit_yield roe return_on_capital net_margin debt_to_equity piotroski altman_z beneish].freeze

    def show
      @tickers = params[:tickers].to_s.split(/[\s,]+/).map(&:upcase).compact_blank
      return if @tickers.empty?

      @prices = @tickers.index_with { |ticker| price_param(params.dig(:prices, ticker)) }.compact
      @comparison = Fundamentalista.compare(*@tickers, prices: @prices)
      @table = @comparison.table(*METRICS)
      @magic_formula = @comparison.magic_formula
    end
  end
end
