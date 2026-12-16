class CreatePrograms < ActiveRecord::Migration[8.1]
  def change
    create_table :programs do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.boolean :is_current

      t.timestamps
    end
  end
end
