class OrdersController < ApplicationController
    before_action :login_required
    before_action :check_buyer, only: [:create]
    before_action :check_seller, only: [:manage_orders]
    
    def new
      @cart = current_user.cart
      @order = Order.new
      @cart_items = @cart.cart_items
      
      # カート内の商品が現在の価格と一致するか確認
      @cart_items.each do |cart_item|
        current_price = cart_item.item.price
        if cart_item.price != current_price
          # 価格が変更されている場合、価格を更新し、警告メッセージを表示
          cart_item.update(price: current_price)
          flash[:alert] = "カート内の商品価格が変更されました。再度注文をお願いします。"
          redirect_to cart_path and return
        end
      end
    end
    
  
    def create
      @order = Order.new(order_params)
      @order.user = current_user
      @order.address = params[:order][:new_address].presence || current_user.address # 新しい住所があれば使用
    
      # カートアイテムを注文アイテムとして追加
      current_user.cart.cart_items.each do |cart_item|
        current_price = cart_item.item.price
        total_price = current_price * cart_item.quantity # 小計を計算
    
        if cart_item.price != total_price
          cart_item.update(price: current_price) # 価格を更新
          flash[:alert] = "商品の価格が変更されました。再度注文をお願いします。"
          redirect_to cart_path and return
        end
    
        @order.order_items.build(
          item: cart_item.item,
          quantity: cart_item.quantity,
          price: current_price,
          delivery: 1
        )
      end
    
      # `order_items` が作成されない場合
      if @order.order_items.empty?
        flash[:alert] = "選択した商品がありません。"
        redirect_to cart_path and return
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
  
    def check_buyer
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
  