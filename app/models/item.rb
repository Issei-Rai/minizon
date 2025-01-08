class Item < ApplicationRecord
    has_many :images, class_name:"ItemImage"


    belongs_to :user
    belongs_to :category
    has_many :cart_items, dependent: :destroy
    has_many :carts, through: :cart_items
    has_many :order_items, dependent: :destroy
    has_many :orders, through: :order_items
    has_many :reviews, dependent: :destroy
    has_many :favorite_items
    has_many :favorite_items_users, through: :favorite_items, source: :user


    validates :name, presence: true
    validates :stock, presence: true, numericality: { greater_than_or_equal_to: 0 }
    validates :new, inclusion: { in: [true, false] }
    validates :status, presence: true, inclusion: { in: [1, 2] }
    validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }


    # お気に入り数順でソートするスコープ
    scope :order_by_favorites, -> {
        left_joins(:favorite_items)
        .group(:id)
        .order('COUNT(favorite_items.id) DESC')
    }



end
