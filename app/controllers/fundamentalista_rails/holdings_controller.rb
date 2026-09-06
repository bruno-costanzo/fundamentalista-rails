# frozen_string_literal: true

module FundamentalistaRails
  # Adds companies to a watchlist and removes them.
  class HoldingsController < ApplicationController
    def show
      @holding = Holding.find(params[:id])
      @snapshots = @holding.snapshots
    end

    def create
      watchlist = Watchlist.find(params[:watchlist_id])
      holding = watchlist.holdings.create!(params.require(:holding).permit(:ticker, :price))
      redirect_to watchlist, notice: "#{holding.ticker} added"
    rescue ActiveRecord::RecordInvalid => e
      redirect_to watchlist, alert: e.message
    end

    def destroy
      holding = Holding.find(params[:id])
      holding.destroy!
      redirect_to holding.watchlist, notice: "#{holding.ticker} removed"
    end
  end
end
