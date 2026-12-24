require "uri"

class AdminUser < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }

  MIN_PASSWORD_LENGTH = (Rails.env.development? || Rails.env.test?) ? 6 : 12

  validates :password, length: { minimum: MIN_PASSWORD_LENGTH }, allow_nil: true
  
  normalizes :email, with: ->(email) { email.strip.downcase }
end
