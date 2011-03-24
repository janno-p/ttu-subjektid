class Address < ActiveRecord::Base
	belongs_to :address_type
	belongs_to :subject_type
	
	def make_secondary
		self.address_type_id = AddressType::SECONDARY_ADDRESS
		save
	end
	
	def make_primary
		if self.subject_type_id == SubjectType::PERSON
		  self.address_type_id = AddressType::PRIMARY_ADDRESS
		else
		  self.address_type_id = AddressType::VENUE_ADDRESS
		end
		save
	end
	
	def primary?
	  if self.subject_type_id == SubjectType::PERSON
	    self.address_type_id == AddressType::PRIMARY_ADDRESS
	  else
	    self.address_type_id == AddressType::VENUE_ADDRESS
	  end
	end
end
