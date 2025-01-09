class Admin::UsersController < Admin::Base
    
    def index
        @users = User.all  
    
        @users = @users.where('business_name LIKE ?', "%#{params[:business_name]}%") if params[:business_name].present?
        @users = @users.where('email LIKE ?', "%#{params[:email]}%") if params[:email].present?
        @users = @users.where('phonenumber LIKE ?', "%#{params[:phonenumber]}%") if params[:phonenumber].present?
    
        @users ||= []
    end

    def show 
        @user = User.find(params[:id])
        if @user.status == 1  
            @orders = @user.orders
        else
            @orders = [] 
        end
    end

    def destroy
        @user = User.find(params[:id])  
        @user.destroy 
        redirect_to admin_users_path, notice: 'ユーザーが削除されました。'
    end

end
  