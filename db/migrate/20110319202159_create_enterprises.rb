class CreateEnterprises < ActiveRecord::Migration
  def self.up
    create_table :enterprises do |t|
      t.text :name
      t.text :full_name
      t.integer :created_by
      t.integer :updated_by
      t.timestamps
    end
    
    add_index :enterprises, :name
    add_index :enterprises, :full_name
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :enterprises)
    end
  end

  def self.down
    drop_table :enterprises
  end
end
