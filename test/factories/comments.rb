# frozen_string_literal: true

FactoryBot.define do
  factory :comment do
    task { nil }
    commenter { nil }
    content { "MyText" }
  end
end
