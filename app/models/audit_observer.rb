class AuditObserver < ActiveRecord::Observer
  observe :enterprise, :person, :user_account
  
  cattr_accessor :current_user
  
  def before_save(record)
    record.updated_by = current_user.subject_id
  end
  
  def before_create(record)
    record.created_by = current_user.subject_id
    record.updated_by = current_user.subject_id
  end
end