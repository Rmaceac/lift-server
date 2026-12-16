class CreatePlannedSets < ActiveRecord::Migration[8.1]
  def change
    create_table :planned_sets do |t|
      t.references :entry, null: false, foreign_key: true
      t.integer :position
      t.string :set_type, null: false, default: "working"
      t.integer :min_reps
      t.integer :max_reps
      t.integer :target_rir
      t.integer :rest_seconds

      t.timestamps
    end
  end
end
