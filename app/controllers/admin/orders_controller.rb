class Admin::OrdersController < Admin::Base
    def index
      @orders = Order.all
    end

end
