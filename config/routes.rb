Rails.application.routes.draw do
  devise_for :users

  root "complaints#index"

  resources :complaints do
    member do
      patch :update_status
    end
    resource :assignment, only: [ :new, :create, :edit, :update ]
  end

  resources :categories, only: [ :index, :new, :create, :destroy ]

  namespace :admin do
    get "dashboard", to: "dashboard#index"
  end
end
