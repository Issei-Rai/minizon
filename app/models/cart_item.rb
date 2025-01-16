class CartItem < ApplicationRecord
    belongs_to :cart
    belongs_to :item
  
    # 小計を計算するメソッド
    def total_price
      item.price * quantity
    end
    
  end
  