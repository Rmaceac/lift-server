require "rails_helper"

RSpec.describe Entry, type: :model do
  it "is invalid without an exercise" do
    day = User.create!(email: "lifter@example.com")
      .programs.create!(name: "Hypertrophy")
      .blocks.create!(name: "Accumulation", position: 0)
      .days.create!(name: "Day A", position: 0)
    entry = day.entries.new(position: 0)

    expect(entry.valid?).to be(false)
    expect(entry.errors[:exercise]).to include("must exist")
  end
end
