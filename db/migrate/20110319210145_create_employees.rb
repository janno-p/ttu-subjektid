class CreateEmployees < ActiveRecord::Migration
  def self.up
    create_table :employees do |t|
      t.integer :person_id
      t.integer :enterprise_id
      t.integer :struct_unit_id
      t.boolean :active
      t.timestamps
    end
    
    add_index :employees, :person_id
    add_index :employees, :enterprise_id
    add_index :employees, :struct_unit_id
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :employees)
    end
  end

  def self.down
    drop_table :employees
  end
end
