# frozen_string_literal: true

module FundamentalistaRails
  # The search box and the company page.
  class CompaniesController < ApplicationController
    def index
      redirect_to company_path(params[:ticker].to_s.strip) if params[:ticker].present?
    end

    def show
      @company = Fundamentalista.company(params[:ticker])
      @financials = @company.financials(limit: 5)
      @year = @company.latest_period
      @price = price_param
      @valuation = @company.valuation(price: @price) if @price
    end
  end
end
