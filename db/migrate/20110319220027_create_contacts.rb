class CreateContacts < ActiveRecord::Migration
  def self.up
    create_table :contacts do |t|
      t.integer :subject_id
      t.integer :contact_type_id
      t.text :value_text
      t.integer :orderby
      t.integer :subject_type_id
      t.text :note
      t.timestamps
    end
    
    add_index :contacts, :subject_id
    add_index :contacts, :subject_type_id
    add_index :contacts, :contact_type_id
    add_index :contacts, :value_text
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :contacts)
    end
  end

  def self.down
    drop_table :contacts
  end
end
