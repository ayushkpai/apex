Rails.application.routes.draw do
  root "home#index"

  resources :cars, only: %i[ index show ], param: :slug
  resources :circuits, only: %i[ index show ], param: :slug
  resources :drivers, only: %i[ index show ], param: :slug
  resources :teams, only: %i[ index show ], param: :slug

  get "search", to: "search#index", as: :search

  namespace :admin do
    get "login", to: "sessions#new", as: :login
    post "login", to: "sessions#create"
    match "logout", to: "sessions#destroy", via: [ :get, :delete ], as: :logout

    root "dashboard#index"

    resources :cars, :circuits, :drivers, :teams
    post "markdown/preview", to: "markdown#preview", as: :markdown_preview
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
