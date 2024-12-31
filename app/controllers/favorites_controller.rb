class FavoritesController < ApplicationController
    before_action :login_required
  
    def create
      @favorite_user = current_user.favorite_users.create(favorite_user_id: params[:user_id])
      if @favorite_user.save
        redirect_to user_path(params[:user_id]), notice: 'お気に入りに登録しました。'
      else
        redirect_to user_path(params[:user_id]), alert: 'お気に入り登録に失敗しました。'
      end
    end
  
    def destroy
      @favorite_user = current_user.favorite_users.find_by(favorite_user_id: params[:user_id])
      if @favorite_user
        @favorite_user.destroy
        redirect_to user_path(params[:user_id]), notice: 'お気に入りから削除しました。'
      else
        redirect_to user_path(params[:user_id]), alert: 'お気に入りから削除できませんでした。'
      end
    end
  end
  