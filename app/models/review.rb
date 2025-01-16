class Review < ApplicationRecord
    belongs_to :user
    belongs_to :item
    validates :rating, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5}
    validates :content, length: { maximum: 200 }, allow_blank: true
  

end
