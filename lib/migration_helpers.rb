require 'active_record/fixtures'

module MigrationHelpers
  def create_lookup_table(table_name)
    create_table table_name do |t|
      t.string :type_name, :limit => 200
    end
    
    directory = %W(#{Rails.root}/db/migrate/data)
    Fixtures.create_fixtures(directory, table_name)
  end
end