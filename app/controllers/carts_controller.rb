class CartsController < ApplicationController
  before_action :check_user_status, only: [:add, :show]

  def add
    @cart = current_user.cart || Cart.create(user: current_user)  # ユーザーのカートを取得、無ければ新規作成
    item = Item.find(params[:item_id])  # 商品を取得

    if cart_item = @cart.cart_items.find_by(item: item)  # すでにカートに入っている商品があるか
      cart_item.increment!(quantity: params[:quantity])  # 数量を増加
    else
      @cart.cart_items.create(item: item, quantity: params[:quantity])  # 新たにカートに商品を追加
    end

    @cart.calculate_total_price  # 合計金額を計算
    redirect_to cart_path, notice: '商品をカートに追加しました。'  # カートの中身ページにリダイレクト
  end

  def show
    @cart = current_user.cart || Cart.create(user: current_user)  # ユーザーのカートを取得、無ければ新規作成
    @cart_items = @cart.cart_items || []  # カートアイテムがなければ空の配列
  end

  private

  def check_user_status
    unless current_user.status == 1  # 購入者としてログインしているか確認
      redirect_to root_path, alert: '購入者としてログインしてください。'  # 購入者以外はリダイレクト
    end
  end
end
