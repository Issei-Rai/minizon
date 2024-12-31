class Admin::PasswordsController < Admin::Base
    def edit
      @admin = Admin.find(params[:admin_id])  # ここで正しいAdminを取得
    end
  
    def update
      @admin = Admin.find(params[:admin_id])
      current_password = params[:admin][:current_password]
  
      if current_password.present? && @admin.authenticate(current_password)
        @admin.assign_attributes(password_params)
        if @admin.save
          redirect_to admin_admin_path(@admin), notice: "パスワードを変更しました。"
        else
          render :edit
        end
      else
        @admin.errors.add(:current_password, :incorrect)
        render :edit
      end
    end
  
    private
  
    def password_params
      params.require(:admin).permit(:password, :password_confirmation)
    end
  end
  