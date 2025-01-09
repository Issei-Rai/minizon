class AccountsController < ApplicationController
    before_action :login_required, except: [:new, :create]
  
    def new
        @user = User.new
    end

    def create
        @user = User.new(params[:account])
        if @user.save
          redirect_to root_path, notice: 'アカウントが作成されました。'
        else
          render :new
        end
    end
    
    def show
      @user = current_user
    end
  
    def edit
      @user = current_user
    end
  
    def update
      @user = current_user
      if @user.update(params[:account])
        redirect_to account_path, notice: 'アカウント情報を更新しました。'
      else
        render :edit
      end
    end

    
    def destroy
        @user = current_user
        @user.destroy
        cookies.delete(:user_id)
        redirect_to root_path, notice: 'アカウントを削除しました。'
    end

  end
  