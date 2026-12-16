class Program < ApplicationRecord
  belongs_to :user
  has_many :blocks, -> { order(:position) }, dependent: :destroy

  validates :name, presence: true
end
