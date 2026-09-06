# frozen_string_literal: true

module FundamentalistaRails
  # Takes a valuation snapshot of a holding.
  class SnapshotsController < ApplicationController
    def create
      holding = Holding.find(params[:holding_id])
      holding.snapshot!
      redirect_to holding.watchlist, notice: "Snapshot of #{holding.ticker} taken"
    end
  end
end
