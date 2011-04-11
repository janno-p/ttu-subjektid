module Extensions
  module Customer
    def self.included(base)
      base.class_eval do
        has_one :customer,
                :foreign_key => 'subject_id',
                :conditions => "subject_type_id = #{base::SUBJECT_TYPE}",
                :readonly => true
      end
    end
    
    def is_customer?
      not self.customer.nil?
    end
  end
end