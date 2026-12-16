class Entry < ApplicationRecord
  belongs_to :day
  belongs_to :exercise
  has_many :planned_sets
end
