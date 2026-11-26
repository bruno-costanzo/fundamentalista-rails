# frozen_string_literal: true

require 'rails'
require 'active_record/railtie'
require 'action_controller/railtie'
require 'action_view/railtie'
require 'fundamentalista-rails'

module Dummy
  class Application < Rails::Application
    config.load_defaults Rails::VERSION::STRING.to_f
    config.root = File.expand_path('..', __dir__)
    config.eager_load = false
    config.secret_key_base = 'dummy'
    config.logger = Logger.new(nil)
    config.cache_store = :memory_store
    config.active_record.dump_schema_after_migration = false
    config.hosts.clear
    config.action_controller.allow_forgery_protection = false

    FundamentalistaRails.parent_controller = 'GatedController'
  end
end
