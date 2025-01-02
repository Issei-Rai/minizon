class Order < ApplicationRecord
    belongs_to :user
    has_many :order_items, dependent: :destroy
    has_many :items, through: :order_items

    def calculate_total_price
        self.total_price = order_items.sum("price * quantity")
        self.quantity = order_items.sum(:quantity)
        save
    end
end
