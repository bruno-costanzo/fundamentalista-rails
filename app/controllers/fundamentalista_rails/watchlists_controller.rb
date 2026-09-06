# frozen_string_literal: true

module FundamentalistaRails
  # Lists, creates and removes watchlists.
  class WatchlistsController < ApplicationController
    def index
      @watchlists = Watchlist.order(:name)
      @watchlist = Watchlist.new
    end

    def show
      @watchlist = Watchlist.find(params[:id])
      @holdings = @watchlist.holdings.includes(:snapshots).order(:ticker)
      @holding = @holdings.build
    end

    def create
      watchlist = Watchlist.create!(params.require(:watchlist).permit(:name))
      redirect_to watchlist
    end

    def destroy
      Watchlist.find(params[:id]).destroy!
      redirect_to watchlists_path, notice: 'Watchlist removed'
    end
  end
end
