class CreatePeople < ActiveRecord::Migration
  def self.up
    create_table :people do |t|
      t.string :first_name, :limit => 100
      t.string :last_name, :limit => 100
      t.string :identity_code, :limit => 20
      t.date :birth_date
      t.integer :created_by
      t.integer :updated_by
      t.timestamps
    end
    
    add_index :people, :first_name
    add_index :people, :last_name
    add_index :people, :identity_code
    add_index :people, :birth_date
    add_index :people, :created_at
    add_index :people, :created_by
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :people)
    end
  end

  def self.down
    drop_table :people
  end
end
