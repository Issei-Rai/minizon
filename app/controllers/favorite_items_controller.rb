class FavoriteItemsController < ApplicationController
    before_action :login_required
  
    def create
      @item = Item.find(params[:item_id])
      @favorite_item = current_user.favorite_items.create(item: @item)
      if @favorite_item.save
        redirect_to @item, notice: 'お気に入りに登録しました。'
      else
        redirect_to @item, alert: 'お気に入り登録に失敗しました。'
      end
    end
  
    def destroy
      @item = Item.find(params[:item_id])
      @favorite_item = current_user.favorite_items.find_by(item: @item)
      if @favorite_item
        @favorite_item.destroy
        redirect_to @item, notice: 'お気に入りから削除しました。'
      else
        redirect_to @item, alert: 'お気に入りから削除できませんでした。'
      end
    end
  end
  