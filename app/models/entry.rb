class Entry < ApplicationRecord
  belongs_to :day
  belongs_to :exercise
  has_many :planned_sets
  validates :weight_unit, inclusion: { in: %w[lb kg] }
end
