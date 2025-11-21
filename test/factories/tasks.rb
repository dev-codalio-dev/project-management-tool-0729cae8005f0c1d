# frozen_string_literal: true

FactoryBot.define do
  factory :task do
    project { nil }
    name { "MyString" }
    description { "MyText" }
    assignee { nil }
    due_date { "2025-11-21 17:25:50" }
    priority { "MyString" }
    status { "MyString" }
  end
end
