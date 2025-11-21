# frozen_string_literal: true

FactoryBot.define do
  factory :feedback do
    organization { nil }
    submitter { nil }
    feedback_text { "MyText" }
  end
end
