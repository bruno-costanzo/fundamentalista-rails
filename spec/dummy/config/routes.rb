# frozen_string_literal: true

Rails.application.routes.draw do
  mount FundamentalistaRails::Engine, at: '/fundamentals'
end
