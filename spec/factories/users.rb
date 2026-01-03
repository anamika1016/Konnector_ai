FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    sequence(:name) { |n| "Test User #{n}" }
    password { "password" }
    role { :student }

    trait :admin do
      role { :admin }
    end

    trait :school_admin do
      role { :school_admin }
      school
    end

    trait :student do
      role { :student }
      school
    end
  end
end
