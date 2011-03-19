require 'migration_helpers'

class CreateSubjectTypes < ActiveRecord::Migration
  extend MigrationHelpers
  
  def self.up
    create_lookup_table :subject_types
  end

  def self.down
    drop_table :subject_types
  end
end
