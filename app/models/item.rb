class Item < ApplicationRecord
    belongs_to :user
    belongs_to :category
    
    validates :name, presence: true
    validates :stock, presence: true, numericality: { greater_than_or_equal_to: 0 }
    validates :new, inclusion: { in: [true, false] }
    validates :status, presence: true, inclusion: { in: [1, 2] }
    validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
