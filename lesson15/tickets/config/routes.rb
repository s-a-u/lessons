Rails.application.routes.draw do
  resources :routes
  resources :railway_stations
  resources :trains
  resources :cars
  resources :tickets
  resources :users

  get "up" => "rails/health#show", as: :rails_health_check

  root "routes#index"
end
