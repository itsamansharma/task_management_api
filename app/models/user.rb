class User < ApplicationRecord
  has_secure_password
  #association
  has_many :projects, dependent: :destroy

  #validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
end
