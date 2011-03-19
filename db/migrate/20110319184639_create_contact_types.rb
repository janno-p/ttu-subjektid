require 'migration_helpers'

class CreateContactTypes < ActiveRecord::Migration
  extend MigrationHelpers
  
  def self.up
    create_lookup_table :contact_types
  end

  def self.down
    drop_table :contact_types
  end
end
