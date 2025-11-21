# frozen_string_literal: true

class Project < ApplicationRecord
  belongs_to :organization
  belongs_to :creator, class_name: "User"
  has_many :tasks, dependent: :destroy

  validates :name, presence: true

  rhino_owner :organization
  rhino_references [ :organization, :creator ]
end
