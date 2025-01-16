class Admin::UsersController < Admin::Base
    
    def index
        @users = User.all  
    
        @users = @users.where('business_name LIKE ?', "%#{params[:business_name]}%") if params[:business_name].present?
        @users = @users.where('email LIKE ?', "%#{params[:email]}%") if params[:email].present?
        @users = @users.where('phonenumber LIKE ?', "%#{params[:phonenumber]}%") if params[:phonenumber].present?
        @users = @users.where('family_name LIKE ?', "%#{params[:family_name]}%") if params[:family_name].present?
        @users = @users.where('given_name LIKE ?', "%#{params[:given_name]}%") if params[:given_name].present?
        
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
        @user = User.find_by(id: params[:id])  # find_byでnilを許容
      
        if @user.nil?
          redirect_to admin_users_path, alert: "指定されたユーザーは存在しません。"
          return
        end
      
        if @user.destroy
          redirect_to admin_users_path, notice: "アカウントが削除されました。"
        else
          redirect_to admin_users_path, alert: @user.errors.full_messages.to_sentence
        end
      end
      

end
  