class CreateEnterprisePersonRelations < ActiveRecord::Migration
  def self.up
    create_table :enterprise_person_relations do |t|
      t.integer :person_id
      t.integer :enterprise_id
      t.integer :enterprise_person_relation_type_id
      t.timestamps
    end
    
    add_index :enterprise_person_relations, :person_id
    add_index :enterprise_person_relations, :enterprise_id
    add_index :enterprise_person_relations, :enterprise_person_relation_type_id, :name => 'index_ent_per_relations_on_ent_per_relation_type_id'
    
    if Rails.env.development?
      directory = %W(#{Rails.root}/db/migrate/dev_data)
      Fixtures.create_fixtures(directory, :enterprise_person_relations)
    end
  end

  def self.down
    drop_table :enterprise_person_relations
  end
end
