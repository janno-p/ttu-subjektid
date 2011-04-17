require 'extensions/address'
require 'extensions/subject_attribute'
require 'extensions/contact'
require 'extensions/subject'
require 'extensions/customer'

class Person < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::PERSON
  
  include Extensions::Subject
  include Extensions::Address
  include Extensions::SubjectAttribute
  include Extensions::Contact
  include Extensions::Customer
  
  validates :first_name, :presence => true
  validates :last_name, :presence => true
  
  def name
    "#{first_name} #{last_name}"
  end
  
  def self.create(params)    
    person = Person.new(params[:subject])
    address = Address.new(params[:address])
    person.main_address = address
    person
  end
end
