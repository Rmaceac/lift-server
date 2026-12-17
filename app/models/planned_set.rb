class PlannedSet < ApplicationRecord
  belongs_to :entry, -> { order(:position) }
  enum :set_type, {
    working: "working", warmup: "warmup", amrap: "amrap", drop_set: "drop_set", myo_reps: "myo_reps"
  }, validate: true
end
