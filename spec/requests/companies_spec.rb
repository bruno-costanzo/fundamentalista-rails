# frozen_string_literal: true

RSpec.describe 'Companies' do
  it 'looks a ticker up from the search box' do
    get '/fundamentals', params: { ticker: ' aapl ' }

    expect(response).to redirect_to('/fundamentals/companies/aapl')
  end

  it 'shows statements, ratios and scores' do
    get '/fundamentals/companies/AAPL'

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('Apple Inc.', 'Fiscal 2025', 'Revenue', 'Piotroski F-score', 'Beneish M-score')
    expect(response.body).not_to include('Valuation at')
  end

  it 'values the company at a given price' do
    get '/fundamentals/companies/AAPL', params: { price: 320 }

    expect(response.body).to include('Valuation at 320.00', 'Market cap', 'PE', 'Altman Z-score', 'Implied growth')
  end

  it 'explains an unknown ticker' do
    get '/fundamentals/companies/NOPE'

    expect(response).to redirect_to('/fundamentals/')
    follow_redirect!
    expect(response.body).to include('EDGAR lists no company under')
  end

  it 'keeps provider responses in the application cache' do
    2.times { get '/fundamentals/companies/AAPL' }

    expect(WebMock).to have_requested(:get, 'https://data.sec.gov/api/xbrl/companyfacts/CIK0000320193.json').once
    expect(Fundamentalista.config.cache).to be_a(FundamentalistaRails::Cache)
  end
end
