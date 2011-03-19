class CreateAddresses < ActiveRecord::Migration
  def self.up
    create_table :addresses do |t|
      t.integer :address_type_id
      t.integer :subject_id
      t.integer :subject_type_id
      t.string :country, :limit => 50
      t.string :county, :limit => 100
      t.string :town_village, :limit => 100
      t.string :street_address, :limit => 100
      t.string :zipcode, :limit => 50
      t.timestamps
    end
    
    add_index :addresses, :address_type_id
    add_index :addresses, :subject_type_id
    add_index :addresses, :country
    add_index :addresses, :county
    add_index :addresses, :town_village
    add_index :addresses, :street_address
    add_index :addresses, :zipcode
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :addresses)
    end
  end

  def self.down
    drop_table :addresses
  end
end
