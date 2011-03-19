class CreateEmployeeRoles < ActiveRecord::Migration
  def self.up
    create_table :employee_roles do |t|
      t.integer :employee_id
      t.integer :employee_role_type_id
      t.boolean :active
      t.timestamps
    end
    
    add_index :employee_roles, :employee_id
    add_index :employee_roles, :employee_role_type_id
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :employee_roles)
    end
  end

  def self.down
    drop_table :employee_roles
  end
end
