class CreateDays < ActiveRecord::Migration[8.1]
  def change
    create_table :days do |t|
      t.references :block, null: false, foreign_key: true
      t.string :name
      t.integer :position

      t.timestamps
    end
  end
end
