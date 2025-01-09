class Admin::OrderItemsController < Admin::Base
        def update
            @order_item = OrderItem.find(params[:id])
            if @order_item.update(order_item_params)
                if params[:redirect_to].present?
                    redirect_to params[:redirect_to], notice: '配送状況が変更されました。'
                else
                    redirect_to admin_orders_path, notice: '配送状況が変更されました。'
                end
            else
                redirect_to admin_orders_path, alert: '配送状況の変更に失敗しました。'
            end
        end
        private
        def order_item_params
          params.require(:order_item).permit(:delivery)
        end
end
