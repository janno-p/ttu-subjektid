class Employee < ActiveRecord::Base
  SUBJECT_TYPE = SubjectType::EMPLOYEE
  belongs_to :person
  belongs_to :enterprise
end
