require 'extensions/subject'
require 'extensions/subject_attribute'

class Customer < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::CUSTOMER
  
  include Extensions::Subject
  include Extensions::SubjectAttribute
  
  validates :subject_id, :presence => true, :uniqueness => { :scope => :subject_type_id }
  validates :subject_type_id, :presence => true
end
