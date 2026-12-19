Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  # Note use of `resource` instead of `resources`
  # because there is only one registration, same with session
  resource :registration, only: [ :new, :create ]

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  resources :jobs
  # get "/jobs", to: "jobs#index"
  # get "/jobs/:id", to: "jobs#show"
  # get "/jobs/new", to: "jobs#new"
  # post"/jobs", to: "jobs#create"
  # get "/jobs/:id/edit", to: "jobs#edit"
  # put "/jobs/:id", to: "jobs#update"
  # patch "/jobs/:id", to: "jobs#update"
  # delete "jobs/:id", to: "jobs#destroy"

  resources :subscribers, only: [ :create ]
  resource :unsubscribe, only: [ :show, :destroy ]

  # Defines the root path route ("/")
  root "jobs#index"
end
