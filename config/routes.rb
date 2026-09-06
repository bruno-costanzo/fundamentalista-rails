# frozen_string_literal: true

FundamentalistaRails::Engine.routes.draw do
  root to: 'companies#index'
  resources :companies, only: :show, param: :ticker
  resource :comparison, only: :show
  resources :watchlists, only: %i[index create show destroy] do
    resources :holdings, only: %i[show create destroy] do
      resources :snapshots, only: :create
    end
  end
end
