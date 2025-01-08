class SearchController < ApplicationController
  def index
    # サイト読み込み時や、検索対象が指定されていない場合、セッションをリセット
    unless params[:query].present? || params[:search_type].present?
      session[:query] = nil
      session[:search_type] = nil
    end

    @query = params[:query] || session[:query]
    @search_type = params[:search_type] || session[:search_type]

    if @search_type == 'users'
      # 出品者の検索
      @users = User.where(status: 2) # 出品者のみ
      @users = @users.where("business_name LIKE ?", "%#{@query}%") if @query.present?
      session[:query] = @query
      session[:search_type] = @search_type
      @items = nil  # 商品一覧を表示させないように明示的にnilを設定
    elsif @search_type == 'items'
      # 商品の検索
      @items = Item.where(status: 1) 
      @items = @items.where("name LIKE ?", "%#{@query}%") if @query.present?

      # オプションのフィルタ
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
      # 特定の出品者の商品リストを取得
      @user = User.find(params[:user_id])
      @items = @user.items.where(status: 1)
    end
  end
end
