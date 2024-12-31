class SellerItemsController < ApplicationController
    before_action :login_required
    before_action :ensure_seller, only: [:edit, :update, :destroy]

    def index
        @items = current_user.items
    end

    def new
        @item =Item.new
    end

    def create
        @item = current_user.items.build(params[:item]) 
        if @item.save
          redirect_to seller_items_path, notice: "商品が登録されました。"
        else
          render :new
        end
    end

    def edit
        @item = current_user.items.find(params[:id])
    end

    def update
        @item = current_user.items.find(params[:id])
        if @item.update(params[:item])
        redirect_to seller_items_path, notice: "商品情報を更新しました。"
        else
        render :edit
        end
    end

    def destroy
        @item = current_user.items.find(params[:id])
        @item.destroy
        redirect_to seller_items_path, notice: "商品を削除しました。"
    end

    private

    def ensure_seller
        unless current_user.status == 2 # 2が出品者の場合
        redirect_to root_path, alert: "出品者のみアクセスできます。"
        end
    end


end
