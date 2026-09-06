# frozen_string_literal: true

RSpec.describe 'Watchlists' do
  it 'creates a watchlist, adds a holding and takes a snapshot' do
    post '/fundamentals/watchlists', params: { watchlist: { name: 'Quality' } }
    watchlist = FundamentalistaRails::Watchlist.last
    expect(response).to redirect_to("/fundamentals/watchlists/#{watchlist.id}")

    post "/fundamentals/watchlists/#{watchlist.id}/holdings", params: { holding: { ticker: 'aapl', price: 320 } }
    holding = watchlist.holdings.first
    expect(holding.ticker).to eq('AAPL')

    post "/fundamentals/watchlists/#{watchlist.id}/holdings/#{holding.id}/snapshots"
    snapshot = holding.snapshots.first
    expect(snapshot.taken_on).to eq(Date.current)
    expect(snapshot.dig(:valuation, :pe)).to be_within(0.1).of(42.9)
    expect(snapshot.dig(:scores, :piotroski)).to eq(8)

    get "/fundamentals/watchlists/#{watchlist.id}"
    expect(response.body).to include('AAPL', '42.9x', 'Snapshot')

    get "/fundamentals/watchlists/#{watchlist.id}/holdings/#{holding.id}"
    expect(response.body).to include('AAPL snapshots', Date.current.to_s, '42.9x', 'Take a snapshot')

    delete "/fundamentals/watchlists/#{watchlist.id}/holdings/#{holding.id}"
    expect(watchlist.holdings.count).to eq(0)
  end

  it 'rejects a duplicate holding with a message' do
    watchlist = FundamentalistaRails::Watchlist.create!(name: 'Dupes')
    watchlist.holdings.create!(ticker: 'AAPL')

    post "/fundamentals/watchlists/#{watchlist.id}/holdings", params: { holding: { ticker: 'AAPL' } }
    follow_redirect!

    expect(response.body).to include('Ticker has already been taken')
  end

  it 'lists and removes watchlists' do
    FundamentalistaRails::Watchlist.create!(name: 'Gone')

    get '/fundamentals/watchlists'
    expect(response.body).to include('Gone')

    delete "/fundamentals/watchlists/#{FundamentalistaRails::Watchlist.last.id}"
    expect(FundamentalistaRails::Watchlist.count).to eq(0)
  end
end
