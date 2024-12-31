class SessionsController < ApplicationController
    def new
      # ログインフォームを表示
    end
  
    def create
      # 一般ユーザーのログイン判定
      @user = User.find_by(email: params[:email])
      @admin = Admin.find_by(email: params[:email])
  
      # ユーザーが一般ユーザーか管理者かを判定
      if @user && @user.authenticate(params[:password])
        session[:user_id] = @user.id
        # ユーザーのstatusに基づいてリダイレクト
        if @user.status == 1
            redirect_to root_path  # 購入者向けTOP画面へ
        elsif @user.status == 2
            redirect_to seller_top_path  # 出品者向けTOP画面へ
        end
      elsif @admin && @admin.authenticate(params[:password])
        session[:admin_id] = @admin.id
        redirect_to admin_root_path, notice: '管理者としてログインしました！'
      else
        flash.now[:alert] = 'メールアドレスまたはパスワードが間違っています。'
        render :new
      end
    end
  
    def destroy
      session[:user_id] = nil
      session[:admin_id] = nil
      redirect_to root_path, notice: 'ログアウトしました。'
    end
  end
  