class Day < ApplicationRecord
  belongs_to :block
  has_many :entries
end
