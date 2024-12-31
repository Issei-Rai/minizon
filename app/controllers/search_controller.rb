class SearchController < ApplicationController
    def index
      # 出品者の検索
      if params[:search_type] == 'users'
        @users = User.where(status: 2) # 出品者のみ
        session[:query] = params[:query]
        session[:search_type] = params[:search_type]
        @users = @users.where("business_name LIKE ?", "%#{params[:query]}%") if params[:query].present?
  
      # 商品の検索（後に実装予定）
      elsif params[:search_type] == 'items'
        @items = Item.where("name LIKE ?", "%#{params[:query]}%") if params[:query].present?
  
      else
        redirect_to root_path, alert: "検索対象を選択してください。"
      end

      if params[:user_id]
        @user = User.find(params[:user_id])
        @items = @user.items
      end
    end
  end
  