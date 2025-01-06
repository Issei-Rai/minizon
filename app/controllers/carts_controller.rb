class CartsController < ApplicationController
  before_action :check_user_status

  def add
    @cart = current_user.cart || Cart.create(user: current_user)  # ユーザーのカートを取得、無ければ新規作成
    item = Item.find(params[:item_id])  # 商品を取得
    quantity = params[:quantity].to_i   # 数量を整数に変換

    # 現在のカート内の商品数量と追加する数量の合計が在庫数を超えないか確認
    total_quantity = @cart.cart_items.where(item: item).sum(:quantity) + quantity
    if total_quantity > item.stock
      # 在庫数を超えている場合はエラーメッセージを表示
      redirect_to cart_path, alert: "在庫数が不足しています。現在の在庫数は #{item.stock} です。"
      return
    end

    # すでにカートに入っている商品があるか
    if cart_item = @cart.cart_items.find_by(item: item)
      cart_item.update(quantity: cart_item.quantity + quantity)  # 数量を増加
    else
      @cart.cart_items.create(item: item, quantity: quantity)  # 新たにカートに商品を追加
    end

    @cart.calculate_total_price  # 合計金額を計算
    redirect_to cart_path, notice: '商品をカートに追加しました。'  # カートの中身ページにリダイレクト
  end

  def show
    @cart = current_user.cart || Cart.create(user: current_user)  # ユーザーのカートを取得、無ければ新規作成
    @cart_items = @cart.cart_items || []  # カートアイテムがなければ空の配列
  end

  def update
    cart_item = CartItem.find(params[:id])
    cart_item.update(quantity: params[:quantity].to_i)  # 数量を更新（to_iで整数化）
    redirect_to cart_path, notice: '数量を更新しました。'
  end

  def destroy
    cart_item = CartItem.find(params[:id])
    cart_item.destroy
    redirect_to cart_path, notice: '商品をカートから削除しました。'
  end

  private

  def check_user_status
    unless current_user.status == 1  # 購入者としてログインしているか確認
      redirect_to root_path, alert: '購入者としてログインしてください。'  # 購入者以外はリダイレクト
    end
  end
end
