class OrderItemsController < ApplicationController
    before_action :login_required
    before_action :check_seller, only: [:update_delivery]
    before_action :check_buyer, only: [:return]
  
    def update_delivery
      @order_item = OrderItem.find(params[:id])
  
      case @order_item.delivery
      when 1
        # 未配送 -> 配送中
        if params[:order_item][:delivery].to_i == 2 && @order_item.update(delivery: 2)
          redirect_to manage_orders_path, notice: "配送状況が更新されました。"
        else
          redirect_to manage_orders_path, alert: "配送状況の更新に失敗しました。"
        end
      when 2
         # 配送中 -> 配送完了
         if params[:order_item][:delivery].to_i == 3 && @order_item.update(delivery: 3)
            redirect_to manage_orders_path, notice: "配送状況が更新されました。"
          else
            redirect_to manage_orders_path, alert: "配送状況の更新に失敗しました。"
          end
      when 5
        # 返品中 -> 返品完了
        if @order_item.update(delivery: 6)
          # 在庫復活
          @order_item.item.update(stock: @order_item.item.stock + @order_item.quantity)
          redirect_to manage_orders_path, notice: '返品処理が完了し、在庫が更新されました。'
        else
          redirect_to manage_orders_path, alert: '返品処理に失敗しました。'
        end
      else
        redirect_to manage_orders_path, alert: '更新できない状態です。'
      end
    end
  
    def return
      @order_item = OrderItem.find(params[:id])
  
      if @order_item.delivery == 3 # 配送完了の場合のみ返品可能（購入者の権限）
        if @order_item.update(delivery: 5)
          redirect_to order_path(@order_item.order), notice: '返品リクエストを送信しました。'
        else
          redirect_to order_path(@order_item.order), alert: '返品リクエストの送信に失敗しました。'
        end
      else
        redirect_to order_path(@order_item.order), alert: '返品できない状態です。'
      end
    end
  
    def cancel
      @order_item = OrderItem.find(params[:id])
  
      if @order_item.delivery == 1 # 未配送のみキャンセル可能
        if @order_item.update(delivery: 4)
          # 在庫復活
          @order_item.item.update(stock: @order_item.item.stock + @order_item.quantity)
          redirect_to order_path(@order_item.order), notice: '商品をキャンセルしました。'
        else
          redirect_to order_path(@order_item.order), alert: '商品キャンセルに失敗しました。'
        end
      else
        redirect_to order_path(@order_item.order), alert: 'キャンセルできない商品です。'
      end
    end
  
    private
  
    def check_seller
      unless current_user.status == 2  # 出品者
        redirect_to root_path, alert: '出品者としてログインしてください。'
      end
    end
  
    def check_buyer
      unless current_user.status == 1  # 購入者
        redirect_to root_path, alert: '購入者としてログインしてください。'
      end
    end
  end
  