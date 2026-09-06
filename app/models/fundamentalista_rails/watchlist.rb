# frozen_string_literal: true

module FundamentalistaRails
  # A named list of companies to follow, each with the price you value it at.
  class Watchlist < ApplicationRecord
    has_many :holdings, dependent: :destroy

    validates :name, presence: true
  end
end
