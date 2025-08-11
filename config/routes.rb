Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :users do
        member do
          get :lobbies
          get :hosted_lobbies
        end
      end

      resources :lobbies do
        member do
          get :members
        end
      end

      resources :lobby_memberships, only: [:create, :destroy]
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end