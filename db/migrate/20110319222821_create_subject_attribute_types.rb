class CreateSubjectAttributeTypes < ActiveRecord::Migration
  def self.up
    create_table :subject_attribute_types do |t|
      t.integer :subject_type_id
      t.string :type_name, :limit => 200
      t.string :data_type, :limit => 100
      t.integer :orderby
      t.boolean :required
      t.boolean :multiple_attributes
      t.boolean :created_by_default
      t.timestamps
    end
    
    add_index :subject_attribute_types, :subject_type_id
    add_index :subject_attribute_types, :type_name
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :subject_attribute_types)
    end
  end

  def self.down
    drop_table :subject_attribute_types
  end
end
