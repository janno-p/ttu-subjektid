class CreateCustomers < ActiveRecord::Migration
  def self.up
    create_table :customers do |t|
      t.integer :subject_id
      t.integer :subject_type_id
    end
    
    add_index :customers, [:subject_id, :subject_type_id], :unique => true
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :customers)
    end
  end

  def self.down
    drop_table :customers
  end
end
