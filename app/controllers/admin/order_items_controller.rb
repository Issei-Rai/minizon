class Admin::OrderItemsController < Admin::Base
        def update
            @order_item = OrderItem.find(params[:id])
            if @order_item.update(order_item_params)
                redirect_to admin_orders_path, notice: '配送状況が変更されました。'
            else
                redirect_to admin_orders_path, alert: '配送状況の変更に失敗しました。'
            end
        end
        private
        def order_item_params
          params.require(:order_item).permit(:delivery)
        end
end
