Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  
  post '/signup', to: 'authentication#signup'
  post '/login', to: 'authentication#login'
  post '/logout', to: 'authentication#logout'

  resources :projects do
    resources :tasks, only: [:index, :create]
  end

  resources :tasks, only: [:index, :show, :update, :destroy]
end
