# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_16_051129) do
  create_table "blocks", force: :cascade do |t|
    t.integer "program_id", null: false
    t.string "name"
    t.integer "position"
    t.integer "weeks_count", default: 1, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["program_id"], name: "index_blocks_on_program_id"
  end

  create_table "days", force: :cascade do |t|
    t.integer "block_id", null: false
    t.string "name"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["block_id"], name: "index_days_on_block_id"
  end

  create_table "entries", force: :cascade do |t|
    t.integer "day_id", null: false
    t.integer "exercise_id", null: false
    t.integer "position"
    t.string "superset_group"
    t.decimal "current_weight", precision: 6, scale: 2
    t.string "weight_unit", default: "lb", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["day_id"], name: "index_entries_on_day_id"
    t.index ["exercise_id"], name: "index_entries_on_exercise_id"
  end

  create_table "exercises", force: :cascade do |t|
    t.string "name"
    t.string "equipment"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "planned_sets", force: :cascade do |t|
    t.integer "entry_id", null: false
    t.integer "position"
    t.string "set_type", default: "working", null: false
    t.integer "min_reps"
    t.integer "max_reps"
    t.integer "target_rir"
    t.integer "rest_seconds"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["entry_id"], name: "index_planned_sets_on_entry_id"
  end

  create_table "programs", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "name", null: false
    t.boolean "is_current", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_programs_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.string "email", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "blocks", "programs"
  add_foreign_key "days", "blocks"
  add_foreign_key "entries", "days"
  add_foreign_key "entries", "exercises"
  add_foreign_key "planned_sets", "entries"
  add_foreign_key "programs", "users"
end
