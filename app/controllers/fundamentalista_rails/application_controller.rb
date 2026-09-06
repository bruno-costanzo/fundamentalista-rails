# frozen_string_literal: true

module FundamentalistaRails
  # Base controller of the engine: turns the gem's errors into flash
  # messages and reads prices from parameters.
  class ApplicationController < ActionController::Base
    protect_from_forgery with: :exception

    rescue_from Fundamentalista::CompanyNotFoundError, Fundamentalista::NoFinancialsError,
                Fundamentalista::UnsupportedPeriodError do |error|
      redirect_to root_path, alert: error.message
    end

    rescue_from Fundamentalista::ConfigurationError do |error|
      render plain: error.message, status: :internal_server_error
    end

    private

    def price_param(value = params[:price])
      value.presence && BigDecimal(value.to_s)
    rescue ArgumentError
      nil
    end
  end
end
