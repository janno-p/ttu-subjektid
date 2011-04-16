require 'extensions/address'
require 'extensions/auditable'
require 'extensions/contact'
require 'extensions/subject'
require 'extensions/customer'

class Enterprise < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::ENTERPRISE
  include Extensions::Subject
  include Extensions::Address
  include Extensions::Auditable
  include Extensions::Contact
  include Extensions::Customer
  has_many :employees
end
