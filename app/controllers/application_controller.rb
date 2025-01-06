class ApplicationController < ActionController::Base
    before_action :update_expiration_time

    helper_method :current_user, :current_admin, :buyer?, :seller?
  
    def current_user
        @current_user ||= User.find_by(id: cookies.signed[:user_id]) if cookies.signed[:user_id]
    end
  
    def current_admin
      @current_admin ||= Admin.find_by(id: cookies.signed[:admin_id]) if cookies.signed[:admin_id]
    end
  
    def logged_in_user?
      current_user.present?
    end
  
    def logged_in_admin?
      current_admin.present?
    end

    def buyer?
        current_user.status == 1
    end

    def seller?
        current_user.status == 2
    end



    class LoginRequired < StandardError; end
    class Forbidden < StandardError; end
    
    if Rails.env.production? || ENV["RESCUE_EXCEPTIONS"]
        rescue_from StandardError, with: :rescue_internal_server_error
        rescue_from ActiveRecord::RecordNotFound, with: :rescue_not_found
        rescue_from ActionController::ParameterMissing, with: :rescue_bad_request
      end
    
      rescue_from LoginRequired, with: :rescue_login_required
      rescue_from Forbidden, with: :rescue_forbidden

    private def login_required
        raise LoginRequired unless current_user || current_admin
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


    private def rescue_bad_request(exception)
        render "errors/bad_request", status: 400, layout: "error",
        formats: [:html]
    end
    
    private def rescue_login_required(exception)
        render "errors/login_required", status: 403, layout: "error",
        formats: [:html]
    end
    
    private def rescue_forbidden(exception)
        render "errors/forbidden", status: 403, layout: "error",
        formats: [:html]
    end
    
    private def rescue_not_found(exception)
        render "errors/not_found", status: 404, layout: "error",
        formats: [:html]
    end
    
    private def rescue_internal_server_error(exception)
        render "errors/internal_server_error", status: 500, layout: "error",
      formats: [:html]
    end


  end
  