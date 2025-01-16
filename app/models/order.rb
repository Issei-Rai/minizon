class Order < ApplicationRecord
    belongs_to :user
    has_many :order_items, dependent: :destroy
    accepts_nested_attributes_for :order_items
    has_many :items, through: :order_items
  
    def calculate_total_price
        total = order_items.sum { |item| item.price * item.quantity }
        update(total_price: total)
    end
        
    # 住所は必須
    validates :address, presence: true, if: -> { new_address.blank? }
  
    # 新規住所
    attr_accessor :new_address
    
    # バリデーション: order_itemsが空の場合は保存しない
    validate :must_have_order_items

    private
  
    def must_have_order_items
      errors.add(:order_items, "が存在しません") if order_items.empty?
    end

      
  end
  