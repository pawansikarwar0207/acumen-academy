require "uri"

class Inquiry < ApplicationRecord
  KINDS = %w[admission information tour contact career donation].freeze
  STATUSES = %w[new reviewing closed].freeze
  GRADES = ["PreK", "K", *("1".."12"), "Not sure"].freeze

  validates :kind, inclusion: { in: KINDS }
  validates :status, inclusion: { in: STATUSES }
  validates :adult_name, presence: true, length: { maximum: 120 }
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }, length: { maximum: 254 }
  validates :phone, length: { maximum: 40 }, allow_blank: true
  validates :grade, inclusion: { in: GRADES }, allow_blank: true
  validates :message, length: { maximum: 2000 }, allow_blank: true
  validates :preferred_date, presence: true, if: -> { kind == "tour" }
  validate :future_tour_date, on: :create
  
  before_validation { self.email = email.to_s.strip.downcase }

  private

  def future_tour_date
    if kind == "tour" && preferred_date.present? && preferred_date < Date.current
      errors.add(:preferred_date, "must be today or later")
    end
  end
end
