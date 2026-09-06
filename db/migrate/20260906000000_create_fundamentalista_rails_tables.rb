# frozen_string_literal: true

class CreateFundamentalistaRailsTables < ActiveRecord::Migration[7.1]
  def change
    create_table :fundamentalista_rails_watchlists do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :fundamentalista_rails_holdings do |t|
      t.references :watchlist, null: false, foreign_key: { to_table: :fundamentalista_rails_watchlists }
      t.string :ticker, null: false
      t.decimal :price, precision: 20, scale: 6
      t.timestamps
      t.index %i[watchlist_id ticker], unique: true
    end

    create_table :fundamentalista_rails_snapshots do |t|
      t.references :holding, null: false, foreign_key: { to_table: :fundamentalista_rails_holdings }
      t.date :taken_on, null: false
      t.decimal :price, precision: 20, scale: 6
      t.text :figures, null: false
      t.timestamps
      t.index %i[holding_id taken_on]
    end
  end
end
