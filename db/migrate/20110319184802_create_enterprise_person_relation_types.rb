require 'migration_helpers'

class CreateEnterprisePersonRelationTypes < ActiveRecord::Migration
  extend MigrationHelpers
  
  def self.up
    create_lookup_table :enterprise_person_relation_types
  end

  def self.down
    drop_table :enterprise_person_relation_types
  end
end
