class Enterprise < ActiveRecord::Base
  has_many :addresses
  has_many :contacts
end
