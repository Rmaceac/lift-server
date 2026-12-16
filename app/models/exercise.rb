class Exercise < ApplicationRecord
  EQUIPMENT = %w[barbell cable dumbbell smith band kettlebell bodyweight
                 plateLoaded selectorized plate ezbar trapbar assist]

  validates :name, presence: true, uniqueness: true
  validates :equipment, inclusion: { in: EQUIPMENT }, allow_nil: true
  has_many :entries, dependent: :restrict_with_error
end
