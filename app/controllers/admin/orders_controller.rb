class Admin::OrdersController < Admin::Base

    # 注文一覧
    def index
      @orders = Order.all
    end

end
