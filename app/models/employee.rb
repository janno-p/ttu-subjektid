class Employee < ActiveRecord::Base
  belongs_to :person
  belongs_to :enterprise
  belongs_to :struct_unit
end
