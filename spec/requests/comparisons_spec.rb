# frozen_string_literal: true

RSpec.describe 'Comparisons' do
  it 'renders the form alone without tickers' do
    get '/fundamentals/comparison'

    expect(response).to have_http_status(:ok)
    expect(response.body).not_to include('Side by side')
  end

  it 'tables the tickers with their prices and the magic formula' do
    get '/fundamentals/comparison', params: { tickers: 'AAPL, NOPE', prices: { 'AAPL' => '320' } }

    expect(response.body).to include('Side by side', 'Magic formula', 'AAPL')
    expect(response.body).not_to include('NOPE</a>')
  end
end
