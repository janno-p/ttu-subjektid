require 'migration_helpers'

class CreateAddressTypes < ActiveRecord::Migration
  extend MigrationHelpers
  
  def self.up
    create_lookup_table :address_types
  end

  def self.down
    drop_table :address_types
  end
end
