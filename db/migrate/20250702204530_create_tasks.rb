class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.string :task
      t.references :category, null: false, foreign_key: true
      t.date :deadline
      t.boolean :status

      t.timestamps
    end
  end
end
