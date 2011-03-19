class StructUnit < ActiveRecord::Base
  belongs_to :enterprise
  belongs_to :upper_unit, :class_name => 'StructUnit'
  has_many :child_units, :class_name => 'StructUnit', :foreign_key => 'upper_unit_id'
  has_many :employees
end
