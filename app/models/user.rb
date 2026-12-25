require "digest"

class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable, :trackable

  ACCOUNT_ROLES = {
    "general_user" => "General User",
    "teacher" => "Teacher",
    "student" => "Student",
    "parent" => "Parent"
  }.freeze

  validates :account_role, inclusion: { in: ACCOUNT_ROLES.keys }

  scope :active_accounts, -> { where(account_active: true) }
  scope :inactive_accounts, -> { where(account_active: false) }
  scope :with_account_role, ->(role) { where(account_role: role) }

  def account_role_label
    ACCOUNT_ROLES.fetch(account_role, "Unknown")
  end

  def has_account_role?(*roles)
    roles.map(&:to_s).include?(account_role)
  end

  def general_user?
    account_role == "general_user"
  end

  def teacher?
    account_role == "teacher"
  end

  def student?
    account_role == "student"
  end

  def parent?
    account_role == "parent"
  end

  def assign_account_role!(new_role)
    with_lock do
      if account_role != new_role
        update!(account_role: new_role, account_session_version: account_session_version + 1, remember_created_at: nil)
      end
    end
  end

  def active_for_authentication?
    super && account_active?
  end

  def inactive_message
    return :account_disabled unless account_active?
    super
  end

  def authenticatable_salt
    salt = super
    return salt if salt.blank? || account_session_version.zero?

    Digest::SHA256.hexdigest("#{salt}:#{account_session_version}")
  end

  def activate_account!
    with_lock do
      update!(account_active: true) unless account_active?
    end
  end

  def deactivate_account!
    with_lock do
      if account_active?
        attributes = {
          account_active: false,
          account_session_version: account_session_version + 1
        }

        attributes[:remember_created_at] = nil if has_attribute?(:remember_created_at)
        attributes[:remember_token] = nil if has_attribute?(:remember_token)

        update!(attributes)
      end
    end
  end       
end
