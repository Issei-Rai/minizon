class AccountsController < ApplicationController
    before_action :login_required, except: [:new, :create]
  

    def new
        @user = User.new
    end

    def create
        @user = User.new(params[:account])
        if @user.save
          cookies[:user_id] = @user.id # 新規登録後に自動ログイン
          redirect_to account_path, notice: 'アカウントが作成されました。'
        else
          flash.now[:alert] = 'アカウント作成に失敗しました。'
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
        flash.now[:alert] = '更新に失敗しました。'
        render :edit
      end
    end

    
    def destroy
        @user = current_user
        @user.destroy
        cookies.delete(:user_id) # ログアウト処理
        redirect_to root_path, notice: 'アカウントを削除しました。'
    end

  end
  