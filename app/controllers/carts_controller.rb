class CartsController < ApplicationController
  before_action :login_required
  before_action :check_buyer

  def add
    @cart = current_user.cart || Cart.create(user: current_user)
    item = Item.find_by(id: params[:item_id])  # 商品が存在しない場合はnilになる
    if item.nil?
      redirect_to cart_path, alert: '商品が削除されているため、カートに追加できません。'
      return
    end
  
    quantity = params[:quantity].to_i
  
    total_quantity = @cart.cart_items.where(item: item).sum(:quantity) + quantity
    if total_quantity > item.stock
      redirect_to cart_path, alert: "在庫数が不足しています。現在の在庫数は #{item.stock} です。"
      return
    end
  
    if cart_item = @cart.cart_items.find_by(item: item)
      cart_item.update(quantity: cart_item.quantity + quantity)
    else
      @cart.cart_items.create(item: item, quantity: quantity, price: item.price)  # 価格を設定
    end
  
    @cart.calculate_total_price
    redirect_to cart_path, notice: '商品をカートに追加しました。'
  end
  
  

  def show
    @cart = current_user.cart || Cart.create(user: current_user) 
    @cart_items = @cart.cart_items || [] 
  
    # 削除されたアイテムがある場合にメッセージを保存
    deleted_items = []
  
    @cart_items.each do |cart_item|
      if cart_item.item.nil? || !cart_item.item.persisted?  # アイテムが存在しないか、削除されている場合
        cart_item.destroy  # カートから削除
        deleted_items << cart_item.item&.name  # 削除されたアイテムの名前を保存
      end
    end
  
    # 削除されたアイテムがあれば、メッセージを表示
    if deleted_items.any?
      flash[:alert] = "以下の商品は削除されているため、カートから削除されました: #{deleted_items.join(', ')}"
    end
  end
  
  def update
    cart_item = CartItem.find(params[:id])
    cart_item.update(quantity: params[:quantity].to_i)  
    redirect_to cart_path, notice: '数量を更新しました。'
  end

  def destroy
    cart_item = CartItem.find(params[:id])
    cart_item.destroy
    redirect_to cart_path, notice: '商品をカートから削除しました。'
  end

  private

  def check_buyer
    unless current_user.status == 1  # 購入者としてログインしているか確認
      redirect_to root_path, alert: '購入者としてログインしてください。'  # 購入者以外はリダイレクト
    end
  end
end
