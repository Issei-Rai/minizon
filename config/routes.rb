Rails.application.routes.draw do
  root "users#top"
  get 'seller_top', to: 'users#seller_top'
  resource :account, only: [:show, :edit, :update, :new, :create, :destroy]
  
  resources :users, only: [:show] do
    resource :favorite, only: [:create, :destroy]
  end


  resource :cart, only: [:show] do
    post 'add', to: 'carts#add' , as: 'add'
  end
  resources :orders, only: [:new, :create, :show]

  resources :items, only: [:index, :show]
  resources :sellera_items, only: [:index, :new, :create, :edit, :update, :destroy]

  namespace :admin do
    root "top#index"
    resources :users, only: [:index, :show, :destroy] # ユーザー管理
    resources :admins, only: [:index, :show, :new, :create, :edit, :update, :destroy] do
      resource :password, only: [:edit, :update], controller: 'passwords', path: 'password'
    end
    resources :categories
  end

  get 'search', to: 'search#index', as: 'search'

  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  resource :password, only:[:show, :edit, :update]
  resource :session, only:[:create,:destroy]  

end
