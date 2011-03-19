class CreateSubjectAttributes < ActiveRecord::Migration
  def self.up
    create_table :subject_attributes do |t|
      t.integer :subject_id
      t.integer :subject_attribute_type_id
      t.integer :subject_type_id
      t.integer :orderby
      t.text :value_text
      t.integer :value_number
      t.date :value_date
      t.integer :data_type
      t.timestamps
    end
    
    add_index :subject_attributes, :subject_id
    add_index :subject_attributes, :subject_attribute_type_id
    add_index :subject_attributes, :subject_type_id
    add_index :subject_attributes, :value_text
    add_index :subject_attributes, :value_number
    add_index :subject_attributes, :value_date
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :subject_attributes)
    end
  end

  def self.down
    drop_table :subject_attributes
  end
end
