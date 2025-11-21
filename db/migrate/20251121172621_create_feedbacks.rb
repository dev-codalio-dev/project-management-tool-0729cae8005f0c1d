class CreateFeedbacks < ActiveRecord::Migration[7.2]
  def change
    create_table :feedbacks do |t|
      t.references :organization, null: false, foreign_key: true
      t.references :submitter, null: false, foreign_key: { to_table: :users }
      t.text :feedback_text, null: false

      t.timestamps
    end
  end
end
