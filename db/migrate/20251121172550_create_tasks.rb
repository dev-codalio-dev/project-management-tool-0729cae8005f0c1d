class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.references :project, null: false, foreign_key: true
      t.string :name, null: false, limit: 255
      t.text :description
      t.references :assignee, null: true, foreign_key: { to_table: :users }
      t.datetime :due_date
      t.string :priority, default: "medium", null: false
      t.string :status, default: "open", null: false

      t.timestamps
    end
  end
end
