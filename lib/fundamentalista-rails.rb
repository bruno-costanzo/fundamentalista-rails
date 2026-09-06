# frozen_string_literal: true

require 'fundamentalista'
require 'rails/engine'
require 'fundamentalista_rails/version'
require 'fundamentalista_rails/cache'
require 'fundamentalista_rails/engine'

# Fundamental analysis inside a Rails application: an engine with company
# pages, peer comparison and watchlists that keep valuation snapshots,
# on top of the fundamentalista gem.
#
#   # config/routes.rb
#   mount FundamentalistaRails::Engine, at: "/fundamentals"
#
module FundamentalistaRails
end
