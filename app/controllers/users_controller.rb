class UsersController < ApplicationController  
    before_action :require_seller, only: [:seller_top]
    def top
    end

    def seller_top
    end

    def show
      # ユーザーの詳細を表示
      @user = User.find(params[:id])
      @items = @user.items
    end


    private

    def require_seller  
        unless seller?
        raise Forbidden # Forbiddenエラーを発生させる
        end
    end


  end
  