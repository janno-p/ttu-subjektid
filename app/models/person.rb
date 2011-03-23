class Person < ActiveRecord::Base
  has_one :primary_address, :class_name => 'Address',
                            :foreign_key => 'subject_id',
                            :conditions => "subject_type_id = #{SubjectType::PERSON} and address_type_id = #{AddressType::PRIMARY_ADDRESS}"
  
  has_many :addresses, :foreign_key => 'subject_id',
                       :conditions => "subject_type_id = #{SubjectType::PERSON} and address_type_id = #{AddressType::SECONDARY_ADDRESS}"
end
