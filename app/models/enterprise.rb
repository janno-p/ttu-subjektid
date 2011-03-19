class Enterprise < ActiveRecord::Base
  has_many :struct_units
  has_many :employees
end
