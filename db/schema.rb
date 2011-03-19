# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended to check this file into your version control system.

ActiveRecord::Schema.define(:version => 20110319223534) do

  create_table "address_types", :force => true do |t|
    t.string "type_name", :limit => 200
  end

  create_table "addresses", :force => true do |t|
    t.integer  "address_type_id"
    t.integer  "subject_id"
    t.integer  "subject_type_id"
    t.string   "country",         :limit => 50
    t.string   "county",          :limit => 100
    t.string   "town_village",    :limit => 100
    t.string   "street_address",  :limit => 100
    t.string   "zipcode",         :limit => 50
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "addresses", ["address_type_id"], :name => "index_addresses_on_address_type_id"
  add_index "addresses", ["country"], :name => "index_addresses_on_country"
  add_index "addresses", ["county"], :name => "index_addresses_on_county"
  add_index "addresses", ["street_address"], :name => "index_addresses_on_street_address"
  add_index "addresses", ["subject_type_id"], :name => "index_addresses_on_subject_type_id"
  add_index "addresses", ["town_village"], :name => "index_addresses_on_town_village"
  add_index "addresses", ["zipcode"], :name => "index_addresses_on_zipcode"

  create_table "contact_types", :force => true do |t|
    t.string "type_name", :limit => 200
  end

  create_table "contacts", :force => true do |t|
    t.integer  "subject_id"
    t.integer  "contact_type_id"
    t.text     "value_text"
    t.integer  "orderby"
    t.integer  "subject_type_id"
    t.text     "note"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "contacts", ["contact_type_id"], :name => "index_contacts_on_contact_type_id"
  add_index "contacts", ["subject_id"], :name => "index_contacts_on_subject_id"
  add_index "contacts", ["subject_type_id"], :name => "index_contacts_on_subject_type_id"
  add_index "contacts", ["value_text"], :name => "index_contacts_on_value_text"

  create_table "customers", :force => true do |t|
    t.integer  "subject_id"
    t.integer  "subject_type_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "customers", ["subject_id"], :name => "index_customers_on_subject_id"
  add_index "customers", ["subject_type_id"], :name => "index_customers_on_subject_type_id"

  create_table "employee_role_types", :force => true do |t|
    t.string "type_name", :limit => 200
  end

  create_table "employee_roles", :force => true do |t|
    t.integer  "employee_id"
    t.integer  "employee_role_type_id"
    t.boolean  "active"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "employee_roles", ["employee_id"], :name => "index_employee_roles_on_employee_id"
  add_index "employee_roles", ["employee_role_type_id"], :name => "index_employee_roles_on_employee_role_type_id"

  create_table "employees", :force => true do |t|
    t.integer  "person_id"
    t.integer  "enterprise_id"
    t.integer  "struct_unit_id"
    t.boolean  "active"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "employees", ["enterprise_id"], :name => "index_employees_on_enterprise_id"
  add_index "employees", ["person_id"], :name => "index_employees_on_person_id"
  add_index "employees", ["struct_unit_id"], :name => "index_employees_on_struct_unit_id"

  create_table "enterprise_person_relation_types", :force => true do |t|
    t.string "type_name", :limit => 200
  end

  create_table "enterprise_person_relations", :force => true do |t|
    t.integer  "person_id"
    t.integer  "enterprise_id"
    t.integer  "enterprise_person_relation_type_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "enterprise_person_relations", ["enterprise_id"], :name => "index_enterprise_person_relations_on_enterprise_id"
  add_index "enterprise_person_relations", ["enterprise_person_relation_type_id"], :name => "index_ent_per_relations_on_ent_per_relation_type_id"
  add_index "enterprise_person_relations", ["person_id"], :name => "index_enterprise_person_relations_on_person_id"

  create_table "enterprises", :force => true do |t|
    t.text     "name"
    t.text     "full_name"
    t.integer  "created_by"
    t.integer  "updated_by"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "enterprises", ["full_name"], :name => "index_enterprises_on_full_name"
  add_index "enterprises", ["name"], :name => "index_enterprises_on_name"

  create_table "people", :force => true do |t|
    t.string   "first_name",    :limit => 100
    t.string   "last_name",     :limit => 100
    t.string   "identity_code", :limit => 20
    t.date     "birth_date"
    t.integer  "created_by"
    t.integer  "updated_by"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "people", ["birth_date"], :name => "index_people_on_birth_date"
  add_index "people", ["created_at"], :name => "index_people_on_created_at"
  add_index "people", ["created_by"], :name => "index_people_on_created_by"
  add_index "people", ["first_name"], :name => "index_people_on_first_name"
  add_index "people", ["identity_code"], :name => "index_people_on_identity_code"
  add_index "people", ["last_name"], :name => "index_people_on_last_name"

  create_table "struct_units", :force => true do |t|
    t.integer  "enterprise_id"
    t.integer  "upper_unit_id"
    t.integer  "level"
    t.string   "name",          :limit => 200
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "struct_units", ["enterprise_id"], :name => "index_struct_units_on_enterprise_id"
  add_index "struct_units", ["name"], :name => "index_struct_units_on_name"
  add_index "struct_units", ["upper_unit_id"], :name => "index_struct_units_on_upper_unit_id"

  create_table "subject_attribute_types", :force => true do |t|
    t.integer  "subject_type_id"
    t.string   "type_name",           :limit => 200
    t.string   "data_type",           :limit => 100
    t.integer  "orderby"
    t.boolean  "required"
    t.boolean  "multiple_attributes"
    t.boolean  "created_by_default"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "subject_attribute_types", ["subject_type_id"], :name => "index_subject_attribute_types_on_subject_type_id"
  add_index "subject_attribute_types", ["type_name"], :name => "index_subject_attribute_types_on_type_name"

  create_table "subject_attributes", :force => true do |t|
    t.integer  "subject_id"
    t.integer  "subject_attribute_type_id"
    t.integer  "subject_type_id"
    t.integer  "orderby"
    t.text     "value_text"
    t.integer  "value_number"
    t.date     "value_date"
    t.integer  "data_type"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "subject_attributes", ["subject_attribute_type_id"], :name => "index_subject_attributes_on_subject_attribute_type_id"
  add_index "subject_attributes", ["subject_id"], :name => "index_subject_attributes_on_subject_id"
  add_index "subject_attributes", ["subject_type_id"], :name => "index_subject_attributes_on_subject_type_id"
  add_index "subject_attributes", ["value_date"], :name => "index_subject_attributes_on_value_date"
  add_index "subject_attributes", ["value_number"], :name => "index_subject_attributes_on_value_number"
  add_index "subject_attributes", ["value_text"], :name => "index_subject_attributes_on_value_text"

  create_table "subject_types", :force => true do |t|
    t.string "type_name", :limit => 200
  end

  create_table "user_accounts", :force => true do |t|
    t.integer  "subject_type_id"
    t.integer  "subject_id"
    t.string   "username",        :limit => 50
    t.string   "passw",           :limit => 300
    t.integer  "status"
    t.date     "valid_from"
    t.date     "valid_to"
    t.integer  "created_by"
    t.integer  "updated_by"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "user_accounts", ["subject_id"], :name => "index_user_accounts_on_subject_id"
  add_index "user_accounts", ["subject_type_id"], :name => "index_user_accounts_on_subject_type_id"
  add_index "user_accounts", ["username", "passw", "status"], :name => "index_user_accounts_on_username_and_passw_and_status"

end
