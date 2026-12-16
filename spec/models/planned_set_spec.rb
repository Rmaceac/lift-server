require "rails_helper"

RSpec.describe PlannedSet, type: :model do
  it "is a working set by default" do
    expect(PlannedSet.new).to be_working
  end

  it "rejects a set type that isn't in the enum" do
    set = PlannedSet.new(set_type: "superset")

    expect(set.valid?).to be(false)
    expect(set.errors[:set_type]).to include("is not included in the list")
  end
end
