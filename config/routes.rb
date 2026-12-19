Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "home#index"
  resources :next_actions, only: %i[index]
    resources :customers, only: %i[index show new create] do
      resources :meetings, only: %i[index show new create] do
        post :organize, on: :collection
        patch :complete, on: :member
      end
    end
end
