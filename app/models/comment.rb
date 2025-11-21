# frozen_string_literal: true

class Comment < ApplicationRecord
  belongs_to :task
  belongs_to :commenter, class_name: "User"

  validates :content, presence: true

  rhino_owner :task
  rhino_references [ :task, :commenter ]
end
