class CreateUserAccounts < ActiveRecord::Migration
  def self.up
    create_table :user_accounts do |t|
      t.integer :subject_type_id
      t.integer :subject_id
      t.string :username, :limit => 50
      t.string :passw, :limit => 300
      t.integer :status
      t.date :valid_from
      t.date :valid_to
      t.boolean :password_never_expires
      t.integer :created_by
      t.integer :updated_by
      t.timestamps
    end
    
    add_index :user_accounts, :username, :unique => true
    add_index :user_accounts, [ :username, :passw, :status ]
    add_index :user_accounts, :subject_type_id
    add_index :user_accounts, :subject_id
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :user_accounts)
    end
  end

  def self.down
    drop_table :user_accounts
  end
end
