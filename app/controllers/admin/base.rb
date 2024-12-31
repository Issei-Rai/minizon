class Admin::Base < ApplicationController
    before_action :require_admin
    private
    def require_admin
        raise Forbidden unless session[:admin_id]
    end
end