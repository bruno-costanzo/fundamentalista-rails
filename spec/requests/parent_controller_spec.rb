# frozen_string_literal: true

RSpec.describe 'Parent controller' do
  it 'runs the callbacks of the controller the host names' do
    get '/fundamentals', headers: { 'X-Deny' => '1' }

    expect(response).to have_http_status(:forbidden)
  end

  it 'inherits from that controller' do
    expect(FundamentalistaRails::ApplicationController.superclass).to eq(GatedController)
  end
end
