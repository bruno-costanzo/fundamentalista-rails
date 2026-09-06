# frozen_string_literal: true

module FundamentalistaRails
  # Mounts the company pages, comparisons and watchlists, and points the
  # fundamentalista gem at the application's cache unless one is set.
  #
  #   mount FundamentalistaRails::Engine, at: "/fundamentals"
  #
  # Configure the gem in an initializer as usual; the engine only adds
  # the cache and the migrations for watchlists.
  class Engine < ::Rails::Engine
    isolate_namespace FundamentalistaRails

    config.after_initialize do
      Fundamentalista.config.cache ||= Cache.new(::Rails.cache) if ::Rails.cache
      Fundamentalista.config.logger = ::Rails.logger
    end
  end
end
