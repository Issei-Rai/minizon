class SessionsController < ApplicationController
    def new
    end
  
    def create
      @user = User.find_by(email: params[:email])
      @admin = Admin.find_by(email: params[:email])
      
      if @user && @user.authenticate(params[:password])
        cookies.signed[:user_id] = { value: @user.id, expires: 1.hour.from_now }  # クッキーにuser_idを保存
        update_expiration_time
        if @user.status == 1
          redirect_to root_path  
        elsif @user.status == 2
          redirect_to seller_top_path 
        end
      elsif @admin && @admin.authenticate(params[:password])
        cookies.signed[:admin_id] = { value: @admin.id, expires: 1.hour.from_now }  # クッキーにadmin_idを保存
        update_expiration_time
        redirect_to admin_root_path, notice: '管理者としてログインしました！'
      else
        if request.referrer&.include?('/login')
          flash[:alert] = "メールアドレスまたはパスワードが間違っています"
          redirect_to login_path
        else
          flash[:alert] = "メールアドレスまたはパスワードが間違っています"
          redirect_to root_path
        end
      end
    end
  

    def destroy
      cookies.delete(:user_id)
      cookies.delete(:admin_id)
      redirect_to root_path, notice: 'ログアウトしました。'
    end

    private
    def update_expiration_time
        
        if cookies.signed[:user_id]
          cookies.signed[:user_id] = {
            value: cookies.signed[:user_id],
            expires: 1.hour.from_now
          }
        end
    
        
        if cookies.signed[:admin_id]
          cookies.signed[:admin_id] = {
            value: cookies.signed[:admin_id],
            expires: 1.hour.from_now
          }
        end
      end
  end
  