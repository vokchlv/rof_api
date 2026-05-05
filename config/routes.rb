Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  scope :api, defaults: { format: :json } do
    post "/auth/login", to: "authentication#login"
    post "/auth/register", to: "authentication#register"
    post "/auth/logout", to: "authentication#logout"
    post "/auth/refresh", to: "authentication#refresh"
    get "/auth/check", to: "authentication#check_token"

    get "/users/data", to: "users#data"

    post "/characters/create", to: "characters#create"
    get "/characters/character/:name", to: "characters#get_character"
    get "/characters", to: "characters#index"
    get "/characters/species", to: "characters#species"
  end


  root "rails/health#show"
end
