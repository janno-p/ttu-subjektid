class CreateStructUnits < ActiveRecord::Migration
  def self.up
    create_table :struct_units do |t|
      t.integer :enterprise_id
      t.integer :upper_unit_id
      t.integer :level
      t.string :name, :limit => 200
      t.timestamps
    end
    
    add_index :struct_units, :enterprise_id
    add_index :struct_units, :upper_unit_id
    add_index :struct_units, :name
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :struct_units)
    end
  end

  def self.down
    drop_table :struct_units
  end
end
