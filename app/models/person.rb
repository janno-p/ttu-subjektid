require 'extensions/address'
require 'extensions/contact'
require 'extensions/subject'
require 'extensions/customer'

class Person < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::PERSON
  include Extensions::Subject
  include Extensions::Address
  include Extensions::Contact
  include Extensions::Customer
end
