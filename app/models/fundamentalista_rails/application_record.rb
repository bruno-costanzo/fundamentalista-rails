# frozen_string_literal: true

module FundamentalistaRails
  # Base record of the engine's tables.
  class ApplicationRecord < ActiveRecord::Base
    self.abstract_class = true
  end
end
