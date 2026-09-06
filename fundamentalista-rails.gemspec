# frozen_string_literal: true

require_relative 'lib/fundamentalista_rails/version'

Gem::Specification.new do |spec|
  spec.name = 'fundamentalista-rails'
  spec.version = FundamentalistaRails::VERSION
  spec.authors = ['Bruno Costanzo']
  spec.email = ['dev.bcostanzo@gmail.com']

  spec.summary = 'Fundamental analysis pages for Rails: companies, comparisons and watchlists.'
  spec.description = 'A mountable engine on top of the fundamentalista gem: look up any listed company, read its ' \
                     'statements, ratios, scores and valuation, compare peers with the magic formula, and keep ' \
                     'watchlists whose valuation snapshots build a history. Uses the application cache for provider data.'
  spec.homepage = 'https://github.com/bruno-costanzo/fundamentalista-rails'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.1.3'

  spec.metadata = {
    'source_code_uri' => spec.homepage,
    'changelog_uri' => "#{spec.homepage}/blob/main/CHANGELOG.md",
    'bug_tracker_uri' => "#{spec.homepage}/issues",
    'rubygems_mfa_required' => 'true'
  }

  spec.files = Dir['{app,config,db,lib}/**/*', 'LICENSE', 'README.md', 'CHANGELOG.md']
  spec.require_paths = ['lib']

  spec.add_dependency 'fundamentalista', '>= 0.1.1'
  spec.add_dependency 'rails', '>= 7.1'
end
