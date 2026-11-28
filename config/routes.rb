Rails.application.routes.draw do
  resource :session
  resource :user, only: %i[ new create ]
  resources :passwords, param: :token
  resources :todos, only: %i[index edit create update destroy]
  root "todos#index"
end
