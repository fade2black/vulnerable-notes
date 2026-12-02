Rails.application.routes.draw do
  root "home#index"

  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get   "signup",       to: "users#new"
  post  "signup",       to: "users#create"
  get   "profile",      to: "users#show"
  get   "profile/edit", to: "users#edit"
  patch "profile",      to: "users#update"
  post  "profile",      to: "users#update"

  resources :notes do
    resources :comments, only: :create
  end

  get "documents",          to: "documents#index"
  get "documents/download", to: "documents#download"

  get "admin", to: "admin#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
