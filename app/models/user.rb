class User < ApplicationRecord
  has_many :programs
  validates :email, presence: true, uniqueness: true
end
