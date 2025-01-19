class UsersController < ApplicationController  
    before_action :check_seller, only: [:seller_top]
    def top
      @top_items = Item.order_by_favorites.limit(10).where(status: 1)
      @categories = Category.all.shuffle.first(4)
    end

    def seller_top
    end

    def show
      @user = User.find(params[:id])
      @items = @user.items.where(status: 1)
    end


    private
    def check_seller
      unless current_user.status == 2 # 2が出品者の場合
      redirect_to root_path, alert: "出品者のみアクセスできます。"
    end
  end
end
  