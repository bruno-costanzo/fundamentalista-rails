# frozen_string_literal: true

require 'fundamentalista'
require 'rails/engine'
require 'active_support/core_ext/module/attribute_accessors'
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
  # The risk free rate and equity premium the pages use for the WACC,
  # as decimals. Set them in an initializer.
  mattr_accessor :risk_free_rate, default: BigDecimal('0.04')
  mattr_accessor :equity_premium, default: BigDecimal('0.05')

  # The controller the engine's controllers inherit from, as a name, so the
  # host's own authentication and callbacks guard the pages. Set it in an
  # initializer; the engine ships no authentication of its own.
  mattr_accessor :parent_controller, default: 'ActionController::Base'
end
