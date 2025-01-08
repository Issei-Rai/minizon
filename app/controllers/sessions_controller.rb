class SessionsController < ApplicationController
    def new
      # ログインフォームを表示
    end
  
    def create
      # 一般ユーザーまたは管理者のログイン判定
      @user = User.find_by(email: params[:email])
      @admin = Admin.find_by(email: params[:email])
  
      # ユーザーが一般ユーザーか管理者かを判定
      if @user && @user.authenticate(params[:password])
        cookies.signed[:user_id] = { value: @user.id, expires: 1.hour.from_now }  # クッキーにuser_idを保存
        update_expiration_time
        if @user.status == 1
          redirect_to root_path  # 購入者向けTOP画面へ
        elsif @user.status == 2
          redirect_to seller_top_path  # 出品者向けTOP画面へ
        end
      elsif @admin && @admin.authenticate(params[:password])
        cookies.signed[:admin_id] = { value: @admin.id, expires: 1.hour.from_now }  # クッキーにadmin_idを保存
        update_expiration_time
        redirect_to admin_root_path, notice: '管理者としてログインしました！'
      else
        flash[:alert] = "メールアドレスまたはパスワードが間違っています"
        redirect_to :root
      end
    end
  

    def destroy
      # ユーザーと管理者のセッションをクッキーから削除
      cookies.delete(:user_id)
      cookies.delete(:admin_id)
      redirect_to root_path, notice: 'ログアウトしました。'
    end

    private
    def update_expiration_time
        # ユーザーのクッキー延長
        if cookies.signed[:user_id]
          cookies.signed[:user_id] = {
            value: cookies.signed[:user_id],
            expires: 1.hour.from_now
          }
        end
    
        # 管理者のクッキー延長
        if cookies.signed[:admin_id]
          cookies.signed[:admin_id] = {
            value: cookies.signed[:admin_id],
            expires: 1.hour.from_now
          }
        end
      end
  end
  