Rails.application.routes.draw do
  get "comments/index"
  get "comments/show"
  get "comments/new"
  get "comments/create"
  get "comments/edit"
  get "comments/update"
  get "comments/destroy"
  get "users/show"
  get "static_pages/home"
  get "static_pages/team"
  get "static_pages/contact"
  get "gossips/index"
  get "gossips/show"
  get "gossips/new"
  get "gossips/create"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  root 'gossips#index'
  # get '/gossips/:id', to: 'gossips#show', as: 'gossip'
  # get 'users/:id', to: 'users#show', as: 'user'
  
  
  resources :gossips do
      resources :comments
  end
  resources :users, only: [:show]
  resources :cities, only: [:index, :show]


# config/routes.rb
get '/contact', to: 'static_pages#contact'
get '/team', to: 'static_pages#team'
get '/home/:first_name', to: 'static_pages#home'


end
