FactoryBot.define do
  factory :batch do
    sequence(:name) { |n| "Batch #{n}" }
    start_date { Date.today }
    end_date { Date.today + 3.months }
    course
  end
end
