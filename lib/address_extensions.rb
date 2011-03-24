module Extensions
  module Address
    def self.included(base)
      base.class_eval do
        has_many :addresses,
                 :foreign_key => 'subject_id',
                 :conditions => "subject_type_id = #{base::SUBJECT_TYPE}",
                 :before_add => :set_subject_type
      end
    end
    
    def main_address=(address)
      new_address = address
      self.addresses.each do |a|
        new_address = a if a == address
        a.make_secondary if a.primary?
      end
      new_address.make_primary
      self.addresses << new_address unless self.addresses.include?(new_address)
    end
	                 
    def main_address
      self.addresses.each { |a| return a if a.primary? }
      nil
    end
  end
end
