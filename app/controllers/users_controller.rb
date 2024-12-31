class UsersController < ApplicationController  

    def top
    end

    def seller_top
    end

    def show
      # ユーザーの詳細を表示
      @user = User.find(params[:id])
      @items = @user.items
    end



  end
  