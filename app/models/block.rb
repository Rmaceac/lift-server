class Block < ApplicationRecord
  belongs_to :program
  has_many :days
end
