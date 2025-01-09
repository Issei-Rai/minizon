Rails.application.routes.draw do
  root "users#top"
  get 'seller_top', to: 'users#seller_top'
  resource :account, only: [:show, :edit, :update, :new, :create, :destroy]
  
  resources :users, only: [:show] do
    resource :favorite, only: [:create, :destroy]
  end
  resources :favorites, only: [:index] do
    resource :favorite_item, only: [:destroy]
  end

  resource :cart, only: [:show] do
    post 'add', to: 'carts#add', as: 'add'
  end

  # 出品者向け注文管理ページへのルート
  get 'orders/manage_orders', to: 'orders#manage_orders', as: :manage_orders
  resources :orders do
    resources :order_items, only: [] do
      patch 'update_delivery', on: :member # order_items内のupdate_deliveryを定義
    end
  end
  resources :orders do
    resources :order_items do
      member do
        patch :cancel    # 既存のキャンセル
        patch :return    # 返品リクエスト
        patch :update_delivery # 出品者による返品完了
      end
    end
  end
  resources :orders, only: [:new, :create, :show, :index] 

  resources :carts, only: [] do
    patch :update, on: :member, as: 'update_cart'
    delete :destroy, on: :member, as: 'delete_cart'
  end
  
  resources :items do
    resources :images, controller: "item_images"
    resource :favorite_item, only: [:create, :destroy]
    resources :reviews, only: [:new, :create, :edit, :update, :destroy] do
      member do
        patch :report
      end
    end
  end
  
  resources :reviews, only: [:index]
  resources :items, only: [:index, :show]
  resources :seller_items, only: [:index, :new, :create, :edit, :update, :destroy]

  namespace :admin do
    root "top#index"
    resources :users, only: [:index, :show, :destroy] # ユーザー管理
    resources :admins, only: [:index, :show, :new, :create, :edit, :update, :destroy] do
      resource :password, only: [:edit, :update], controller: 'passwords', path: 'password'
    end
    resources :categories
    resources :reviews, only: [:index, :destroy]
    resources :items do
      member do
        patch :toggle_status  # 出品停止/再開
      end
    end
    resources :orders, only: [:index]
    resources :order_items, only: [:update]
  end

  resources :rooms, only: [:index, :new, :create, :show] do
    resources :messages, only: [:create]
    collection do
      post :search_user
    end
  end
  

  get 'search', to: 'search#index', as: 'search'

  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  resource :password, only:[:show, :edit, :update]
  resource :session, only:[:create, :destroy]
end
