Rails.application.routes.draw do
  root "users#index"
  resource :account, only: [:show, :edit, :update, :new, :create, :destroy]
  
  namespace :admin do
    root "top#index"
    resources :users, only: [:index, :show, :destroy] # ユーザー管理
    resources :admins, only: [:index, :show, :new, :create, :edit, :update, :destroy] do
      resource :password, only: [:edit, :update], controller: 'passwords', path: 'password'
    end
  end
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  resource :password, only:[:show, :edit, :update]
  resource :session, only:[:create,:destroy]  

end
