class OrdersController < ApplicationController
    before_action :login_required
    before_action :check_user, only: [:create]
    before_action :check_seller, only: [:manage_orders]
  
    def new
      @cart = current_user.cart
      @order = Order.new
      @cart_items = @cart.cart_items
    end
  
    def create
        @order = Order.new(order_params)
        @order.user = current_user
        @order.address = params[:order][:new_address].presence || current_user.address # 新しい住所があれば使用
      
        # カートアイテムを注文アイテムとして追加
        current_user.cart.cart_items.each do |cart_item|
          @order.order_items.build(
            item: cart_item.item,
            quantity: cart_item.quantity,
            price: cart_item.item.price, # 商品の価格を保存
            delivery: 1 # 仮の配送方法
          )
        end
      
        if @order.save
          # 在庫を減少させる処理
          @order.order_items.each do |order_item|
            item = order_item.item
            if item.stock >= order_item.quantity
              item.decrement!(:stock, order_item.quantity) # 在庫を減少
            else
              # 在庫不足時の処理
              @order.destroy
              flash[:alert] = "在庫が不足しています：#{item.name}"
              redirect_to cart_path and return
            end
          end
      
          # カートを空にする
          current_user.cart.cart_items.destroy_all
      
          redirect_to order_path(@order), notice: '注文が完了しました'
        else
          @cart = current_user.cart
          @cart_items = @cart.cart_items
          render :new
        end
      end
      
  
    def index
      @orders = current_user.orders.includes(:order_items) # 現在のユーザーの注文を取得
    end
  
    def show
      @order = Order.includes(:order_items).find(params[:id])
    end
  
    def manage_orders
      # 現在のユーザーが出品した商品の注文を取得
      @orders = Order.joins(order_items: :item)
                     .where("items.user_id = ?", current_user.id)
                     .distinct
    end
  
    private
  
    def order_params
      params.require(:order).permit(:new_address, order_items_attributes: [:item_id, :quantity])
    end
  
    def check_user
      unless current_user.status == 1 # 購入者（status == 1）のみ
        redirect_to root_path, alert: '購入者としてログインしてください。'
      end
    end
  
    def check_seller
      unless current_user.status == 2
        redirect_to root_path, alert: "このページにアクセスする権限がありません。"
      end
    end
  end
  