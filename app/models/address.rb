class Address < ActiveRecord::Base
  belongs_to :address_type
  belongs_to :person, :foreign_key => 'subject_id'
  belongs_to :subject_type
end
