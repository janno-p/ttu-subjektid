require 'address_extensions'
require 'contact_extensions'
require 'subject_extensions'

class Enterprise < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::ENTERPRISE
  include Extensions::Subject
  include Extensions::Address
  include Extensions::Contact
  has_many :employees
end
