class CreateExercises < ActiveRecord::Migration[8.1]
  def change
    create_table :exercises do |t|
      t.string :name
      t.string :equipment
      t.text :notes

      t.timestamps
    end
  end
end
