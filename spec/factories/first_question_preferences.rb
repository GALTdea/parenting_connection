FactoryBot.define do
  factory :first_question_preference do
    association :child_profile
    first_question_style { "playful" }
    first_question_depth { "light" }
    completed_at { Time.current }
  end
end
