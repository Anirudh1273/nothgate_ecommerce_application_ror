Rails.application.routes.draw do
  get "carts/show"
  # Auth routes (already there if you ran the generator)
  resource :session
  resources :users
  
  # Product and Order routes
  resources :products
  resources :line_items
  resources :orders
  resources :carts, only: [:show, :destroy]
  resources :passwords, param: :token
  # The Welcome Page
  root "products#index"
end