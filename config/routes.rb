Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  resources :tasks, only: [:create, :update, :destroy] do
    resources :task_shares, only: [:create]
  end
end
