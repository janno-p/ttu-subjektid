require 'migration_helpers'

class CreateEmployeeRoleTypes < ActiveRecord::Migration
  extend MigrationHelpers
  
  def self.up
    create_lookup_table :employee_role_types
  end

  def self.down
    drop_table :employee_role_types
  end
end
