Rails.application.routes.draw do
  resources :reviews
  resources :orders
  resources :cartitems
  resources :carts
  get "shopper/index"
  resources :products

  get "/", to: 'shopper#index', as: 'shopper'   #shopper_url
  get "shopper/:id", to: "shopper#show", as: "shopper_product"

  resources :users, only: [:new, :create]
  get    "/login",  to: "sessions#new",     as: "login"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy", as: "logout"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
