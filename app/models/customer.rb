class Customer < ActiveRecord::Base
  validates :subject_id, :presence => true, :uniqueness => { :scope => :subject_type_id }
  validates :subject_type_id, :presence => true
end
