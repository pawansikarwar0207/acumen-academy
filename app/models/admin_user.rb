require "uri"

class AdminUser < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }

  validates :password, length: { minimum: 12 }, allow_nil: true
  
  normalizes :email, with: ->(email) { email.strip.downcase }
end
