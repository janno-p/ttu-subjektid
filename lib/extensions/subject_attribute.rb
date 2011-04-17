module Extensions
  module SubjectAttribute
    def self.included(base)
      base.class_eval do
        has_many :properties, :class_name => "SubjectAttribute",
                              :foreign_key => :subject_id,
                              :conditions => "subject_type_id = #{base::SUBJECT_TYPE}",
                              :before_add => :set_subject_type
      end
    end
  end
end