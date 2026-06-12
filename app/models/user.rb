class User < ApplicationRecord
  has_secure_password
  has_one :cart   # user can only have one cart
  has_many :orders
  has_many :reviews

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, allow_nil: true
end