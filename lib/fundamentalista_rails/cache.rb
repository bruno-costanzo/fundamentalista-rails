# frozen_string_literal: true

module FundamentalistaRails
  # Keeps provider responses in the application's cache store for a day,
  # so a company page costs one download and a screen over a watchlist
  # does not hammer the SEC.
  class Cache
    attr_reader :store, :expires_in

    def initialize(store, expires_in: 1.day)
      @store = store
      @expires_in = expires_in
    end

    def fetch(key, &)
      store.fetch(key, expires_in: expires_in, &)
    end
  end
end
