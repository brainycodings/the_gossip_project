class User < ApplicationRecord
  belongs_to :city
  has_many :gossips
  has_many :comments, dependent: :destroy
  has_secure_password
end
