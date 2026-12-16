class CreatePrograms < ActiveRecord::Migration[8.1]
  def change
    create_table :programs do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.boolean :is_current, null: false, default: false

      t.timestamps
    end
  end
end
