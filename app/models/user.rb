class User < ApplicationRecord
  has_many :programs, dependent: :destroy
  validates :email, presence: true, uniqueness: true
end
