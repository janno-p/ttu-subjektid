require 'digest/md5'
require 'extensions/auditable'

class UserAccount < ActiveRecord::Base
  include Extensions::Auditable
  
  belongs_to :employee, :foreign_key => 'subject_id'
  
  attr_accessor :password_confirmation
  
  validates :username, :presence => true, :uniqueness => true
  validates :password, :confirmation => true
  validates :passw, :presence => true
  
  def password
    @password
  end
  
  def password=(pwd)
    @password = pwd
    return if @password.blank?
    self.passw = UserAccount.encrypt_password(pwd)
  end
  
  def self.authenticate!(name, password)
    user = self.find_by_username(name)
    unless user.nil?
      expected_password = self.encrypt_password(password)
      user = nil unless user.passw == expected_password
    end
    user
  end
  
private

  def self.encrypt_password(password)
    Digest::MD5.hexdigest(password)
  end
end
