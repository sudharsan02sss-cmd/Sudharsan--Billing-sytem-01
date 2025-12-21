Rails.application.routes.draw do  

  resources :bills, only: [:new, :create, :show]
  resources :purchases, only: [:index, :show]
  resources :products, only: [:new, :create, :index, :show]

  root "bills#new"

  get "purchases/index"
  get "purchases/show"
  get "bills/new"
  get "bills/create"
  get "bills/show"
  get "products/new"
  get "products/create"
  get "products/show"

  get "up" => "rails/health#show", as: :rails_health_check

  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
