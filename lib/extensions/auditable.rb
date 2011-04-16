module Extensions
  module Auditable
    def self.included(base)
      base.class_eval do
        before_save do
          self.updated_by = current_user.subject_id
        end
        
        before_create do
          self.created_by = current_user.subject_id
        end
      end
    end
  end
end
