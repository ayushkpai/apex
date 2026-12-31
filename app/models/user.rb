class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, presence: true, uniqueness: true

  validate :single_admin_account, on: :create

  private
    def single_admin_account
      errors.add(:base, "Apex allows only one Admin account") if User.exists?
    end
end
