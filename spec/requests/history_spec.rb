# frozen_string_literal: true

RSpec.describe 'Valuation history' do
  let(:base) { 'https://financialmodelingprep.com/stable/' }
  let(:key) { { apikey: 'test-key', symbol: 'AAPL' } }

  before do
    Fundamentalista.config.fmp_api_key = 'test-key'
    Fundamentalista.config.default_provider = :fmp
    stub_json("#{base}profile", 'fmp_profile_aapl', query: key)
    stub_json("#{base}quote", 'fmp_quote_aapl', query: key)
    stub_json("#{base}analyst-estimates", 'fmp_analyst_estimates_aapl', query: key.merge(period: 'annual', limit: 10))
    %w[income-statement balance-sheet-statement cash-flow-statement].each do |endpoint|
      stub_json("#{base}#{endpoint}", "fmp_#{endpoint.tr('-', '_')}_aapl", query: key.merge(period: 'annual', limit: 5))
    end
    stub_request(:get, "#{base}historical-price-eod/light").with(query: hash_including(symbol: 'AAPL'))
                                                           .to_return(status: 200, body: recorded('fmp_prices_light_aapl'), headers: { 'Content-Type' => 'application/json' })
    stub_request(:get, "#{base}historical-price-eod/dividend-adjusted").with(query: hash_including(symbol: 'AAPL'))
                                                                       .to_return(status: 200, body: recorded('fmp_prices_adjusted_aapl'), headers: { 'Content-Type' => 'application/json' })
  end

  after { Fundamentalista.config.default_provider = :edgar }

  it 'shows each fiscal year at its closing price and the WACC from the beta' do
    get '/fundamentals/companies/AAPL', params: { price: 320 }

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('Valuation history', '2025', '255.46', 'WACC (beta 1.09)', 'Intrinsic value at WACC')
  end
end
