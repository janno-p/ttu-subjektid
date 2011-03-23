class Enterprise < ActiveRecord::Base
  has_one :venue_address, :class_name => 'Address',
                          :foreign_key => 'subject_id',
                          :conditions => "subject_type_id = #{SubjectType::ENTERPRISE} and address_type_id = #{AddressType::VENUE_ADDRESS}"
  
  has_many :addresses, :foreign_key => 'subject_id',
                       :conditions => "subject_type_id = #{SubjectType::ENTERPRISE} and address_type_id = #{AddressType::SECONDARY_ADDRESS}"
end
