class Cart < ApplicationRecord
    belongs_to :user
    has_many :cart_items, dependent: :destroy
    has_many :items, through: :cart_items
  
    # 合計金額を計算するメソッド
    def calculate_total_price
      self.price = cart_items.sum(&:total_price) # 各CartItemの小計の合計をカートの価格に設定
      save
    end
end
