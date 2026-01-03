Rails.application.routes.draw do
  devise_for :users

  namespace :admin do
    resources :schools, only: [ :index, :new, :create ]
    resources :school_admins, only: [ :index, :new, :create ]
    root to: "schools#index"
  end

  resources :schools, only: [ :edit, :update ]
  resources :courses
  resources :batches do
    resources :enrollments, only: [ :create ]
  end
  resources :enrollments, only: [ :index, :update ]

  namespace :api do
    namespace :v1 do
      resources :schools, only: [ :index, :show ]
      resources :courses, only: [ :index, :show ]
      resources :batches, only: [ :index, :show ]
      resources :enrollments, only: [ :index, :create, :update ]
    end
  end

  get "dashboard", to: "dashboard#index"

  root to: "dashboard#index"

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check
end
