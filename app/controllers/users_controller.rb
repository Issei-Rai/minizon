class UsersController < ApplicationController  
  
    def show
      # ユーザーの詳細を表示
      @user = User.find(params[:id])
    end

  end
  