require 'extensions/subject'

class Employee < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::EMPLOYEE
  include Extensions::Subject
  belongs_to :person
  belongs_to :enterprise
end
