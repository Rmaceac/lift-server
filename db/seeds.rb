# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#
[
  { name: "High Bar Squat", equipment: "barbell" },
  { name: "Bench Press", equipment: "barbell" },
  { name: "Pull-up", equipment: "bodyweight" }
].each do |attrs|
  Exercise.find_or_create_by!(attrs)
end

squat = Exercise.find_by!(name: "High Bar Squat")
bench = Exercise.find_by!(name: "Bench Press")
pull_up = Exercise.find_by!(name: "Pull-up")

me = User.find_or_create_by!(email: "me@example.com") { |user| user.name = "Me" }

me.programs.find_by(name: "Starter Hypertrophy")&.destroy
program = me.programs.create!(name: "Starter Hypertrophy", is_current: true)

[ "Accumulation", "Intensification" ].each_with_index do |block_name, b|
  block = program.blocks.create!(name: block_name, position: b, weeks_count: 4)
  [ [ "Day A", [ squat, bench ] ], [ "Day B", [ squat, pull_up ] ] ].each_with_index do |(day_name, exercises), d|
    day = block.days.create!(name: day_name, position: d)
    exercises.each_with_index do |exercise, e|
      entry = day.entries.create!(exercise: exercise, position: e, current_weight: 60, weight_unit: "lb")
      entry.planned_sets.create!(position: 0, set_type: "warmup", min_reps: 8, max_reps: 8, rest_seconds: 60)
      3.times { |s| entry.planned_sets.create!(position: s + 1, min_reps: 8, max_reps: 12, target_rir: 2, rest_seconds: 120) }
    end
  end
end
