class OrderItem < ApplicationRecord
    belongs_to :order
    belongs_to :item
  
    validates :quantity, :price, presence: true
  
    # 注文アイテムが保存された後に合計金額を更新
    after_save :update_order_total_price
    # 注文アイテムが削除された後に合計金額を更新
    after_destroy :update_order_total_price
  
    private
  
    def update_order_total_price
      order.calculate_total_price  # 注文の合計金額を再計算
    end
  end
  