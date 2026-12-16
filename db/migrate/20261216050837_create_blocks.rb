class CreateBlocks < ActiveRecord::Migration[8.1]
  def change
    create_table :blocks do |t|
      t.references :program, null: false, foreign_key: true
      t.string :name
      t.integer :position
      t.integer :weeks_count, null: false, default: 1

      t.timestamps
    end
  end
end
