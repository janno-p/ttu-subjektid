require 'address_extensions'
require 'contact_extensions'
require 'subject_extensions'

class Person < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::PERSON
  include Extensions::Subject
  include Extensions::Address
  include Extensions::Contact
end
