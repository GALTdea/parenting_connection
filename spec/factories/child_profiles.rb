FactoryBot.define do
  factory :child_profile do
    association :user
    name { "Avery" }
    age_years { 7 }
  end
end
