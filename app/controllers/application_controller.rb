class ApplicationController < ActionController::Base
    helper_method :current_user, :current_admin
  
    def current_user
      @current_user ||= User.find(session[:user_id]) if session[:user_id]
    end
  
    def current_admin
      @current_admin ||= Admin.find(session[:admin_id]) if session[:admin_id]
    end
  
    def logged_in_user?
      current_user.present?
    end
  
    def logged_in_admin?
      current_admin.present?
    end
  end
  