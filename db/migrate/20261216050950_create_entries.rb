class CreateEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :entries do |t|
      t.references :day, null: false, foreign_key: true
      t.references :exercise, null: false, foreign_key: true
      t.integer :position
      t.string :superset_group
      t.decimal :current_weight
      t.string :weight_unit
      t.text :notes

      t.timestamps
    end
  end
end
