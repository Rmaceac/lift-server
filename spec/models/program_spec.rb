require "rails_helper"

RSpec.describe Program, type: :model do
  it "lists blocks in position order" do
    program = User.create!(email: "lifter@example.com").programs.create!(name: "Hypertrophy")
    program.blocks.create!(name: "Intensification", position: 1)
    program.blocks.create!(name: "Accumulation", position: 0)

    expect(program.blocks.map(&:name)).to eq([ "Accumulation", "Intensification" ])
  end

  it "destroys everything inside it, but not the exercise" do
    squat = Exercise.create!(name: "Squat")
    program = User.create!(email: "lifter@example.com").programs.create!(name: "Hypertrophy")
    day = program.blocks.create!(name: "Accumulation", position: 0).days.create!(name: "Day A", position: 0)
    entry = day.entries.create!(exercise: squat, position: 0)
    entry.planned_sets.create!(position: 0, min_reps: 8, max_reps: 12)
    entry.planned_sets.create!(position: 1, min_reps: 8, max_reps: 12)

    expect { program.destroy }.to change(PlannedSet, :count).by(-2)
    expect(Exercise.exists?(squat.id)).to be(true)
  end
end
