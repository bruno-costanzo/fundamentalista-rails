# frozen_string_literal: true

ENV['RAILS_ENV'] = 'test'

require_relative 'dummy/config/environment'
require 'rspec/rails'
require 'webmock/rspec'

ActiveRecord::Migration.verbose = false
ActiveRecord::MigrationContext.new(File.expand_path('../db/migrate', __dir__)).migrate

RSpec.configure do |config|
  config.disable_monkey_patching!
  config.use_transactional_fixtures = true
  config.infer_spec_type_from_file_location!
  config.order = :random

  config.before do
    Fundamentalista.config.edgar_user_agent = 'Fundamentalista specs specs@example.com'
    Rails.cache.clear
    stub_json('https://www.sec.gov/files/company_tickers.json', 'edgar_company_tickers')
    stub_json('https://data.sec.gov/api/xbrl/companyfacts/CIK0000320193.json', 'edgar_companyfacts_aapl')
  end

  def recorded(name)
    File.read(File.join(__dir__, 'fixtures', "#{name}.json"))
  end

  def stub_json(url, name, query: nil)
    stub_request(:get, url).with(query: query || {})
                           .to_return(status: 200, body: recorded(name), headers: { 'Content-Type' => 'application/json' })
  end
end
