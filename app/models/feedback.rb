# frozen_string_literal: true

class Feedback < ApplicationRecord
  belongs_to :organization
  belongs_to :submitter, class_name: "User"

  validates :feedback_text, presence: true

  rhino_owner :organization
  rhino_references [ :organization, :submitter ]
end
