Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Devise routes for authentication
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }

  # Main application (no subdomain)
  root "pages#home"

  # Dashboard (for authenticated users/creators)
  # namespace :dashboard do
  #   root to: "overview#index"
  #   resources :products do
  #     resources :tiers
  #     resources :posts
  #     resources :subscribers, only: [:index]
  #   end
  #   resources :subscriptions, only: [:index]
  #   resource :profile
  #   resource :stripe_account
  # end

  # Subdomain routing for creator pages
  constraints(lambda { |request| request.subdomain.present? && !%w[www api admin].include?(request.subdomain) }) do
    scope module: :creators do
      root to: "profiles#show", as: :creators_root
      resources :posts, only: [:index, :show], param: :slug
      get "/join", to: "memberships#new", as: :join
      post "/join", to: "memberships#create"
    end
  end
end
