class Admin::UsersController < Admin::Base
    
    def index
        @users = User.all  # 初期状態では全てのユーザーを取得
    
        # 検索条件に基づいてユーザーを絞り込む
        @users = @users.where('business_name LIKE ?', "%#{params[:business_name]}%") if params[:business_name].present?
        @users = @users.where('email LIKE ?', "%#{params[:email]}%") if params[:email].present?
        @users = @users.where('phonenumber LIKE ?', "%#{params[:phonenumber]}%") if params[:phonenumber].present?
    
        # 検索後にフィルタリングされた結果を @users に格納
        @users ||= []
    end

    def show 
        @user = User.find(params[:id])
        if @user.status == 1  # 購入者の場合
            @orders = @user.orders
        else
            @orders = []  # 購入者でない場合、注文履歴は表示しない
        end
    end

    def destroy
        @user = User.find(params[:id])  # 削除対象のユーザーを取得
        @user.destroy  # ユーザーを削除
        redirect_to admin_users_path, notice: 'ユーザーが削除されました。'
    end

end
  