class SearchController < ApplicationController
  def index
    unless params[:query].present? || params[:search_type].present?
      session[:query] = nil
      session[:search_type] = nil
    end

    @query = params[:query] || session[:query]
    @search_type = params[:search_type] || session[:search_type]

    if @search_type == 'users'
      @users = User.where(status: 2)
      @users = @users.where("business_name LIKE ?", "%#{@query}%") if @query.present?
      session[:query] = @query
      session[:search_type] = @search_type
      @items = nil  
    elsif @search_type == 'items'
      @items = Item.where(status: 1) 
      @items = @items.where("name LIKE ?", "%#{@query}%") if @query.present?

      if params[:min_price].present?
        @items = @items.where("price >= ?", params[:min_price].to_f)
      end
      if params[:max_price].present?
        @items = @items.where("price <= ?", params[:max_price].to_f)
      end
      if params[:category_id].present?
        @items = @items.where(category_id: params[:category_id])
      end

      session[:query] = @query
      session[:search_type] = @search_type
    else
      session[:query] = nil
      session[:search_type] = nil
      redirect_to root_path, alert: "検索対象を選択してください。"
      return
    end

    if params[:user_id]
      @user = User.find(params[:user_id])
      @items = @user.items.where(status: 1)
    end
  end
end
