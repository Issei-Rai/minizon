class OrderItem < ApplicationRecord
    belongs_to :order
    belongs_to :item
  
    def calculate_price
      self.price = item.price * quantity
    end
end
