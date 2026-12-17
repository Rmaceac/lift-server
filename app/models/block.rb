class Block < ApplicationRecord
  belongs_to :program
  has_many :days, -> { order(:position) }, dependent: :destroy
end
