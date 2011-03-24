class Enterprise < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::ENTERPRISE
	
	has_many :addresses, :foreign_key => 'subject_id',
	                     :conditions => "subject_type_id = #{SUBJECT_TYPE}",
	                     :before_add => :set_subject_type

	def venue_address=(address)
    new_address = address
    self.addresses.each do |a|
      new_address = a if a == address
      a.make_secondary if a.primary?
    end
    new_address.make_primary
    self.addresses << new_address unless self.addresses.include?(new_address)
  end
	                     
  def venue_address
    self.addresses.each do |a|
      return a if a.primary?
    end
    nil
  end
  
private
	
	def set_subject_type(address)
		address.subject_type = SubjectType::find(SUBJECT_TYPE)
	end
end
