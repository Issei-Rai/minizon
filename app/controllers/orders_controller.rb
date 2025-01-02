class OrdersController < ApplicationController
    before_action :login_required
  
    def new
      @cart = current_user.cart
      @order = Order.new
      @order_items = @cart.cart_items
    end
  
    def create
      @cart = current_user.cart
      @order = current_user.orders.create
      @cart.cart_items.each do |cart_item|
        @order.order_items.create(item: cart_item.item, quantity: cart_item.quantity, price: cart_item.total_price)
      end
      @order.calculate_total_price # 合計金額を計算
      @cart.cart_items.destroy_all # カート内の商品をクリア
  
      redirect_to order_path(@order), notice: '注文が完了しました。'
    end
  
    def show
      @order = Order.find(params[:id])
    end
  end
  