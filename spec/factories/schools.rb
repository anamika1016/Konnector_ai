FactoryBot.define do
  factory :school do
    sequence(:name) { |n| "School #{n}" }
    address { "123 Main St" }
    contact_number { "555-0123" }
  end
end
