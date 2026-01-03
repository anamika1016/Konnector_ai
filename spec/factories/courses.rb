FactoryBot.define do
  factory :course do
    sequence(:name) { |n| "Course #{n}" }
    description { "Test Description" }
    school
  end
end
