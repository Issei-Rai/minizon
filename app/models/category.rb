class Category < ApplicationRecord
    has_many :items
    validates :name, length: { maximum: 20, allow_blank: true}, presence: true, uniqueness:true
    before_destroy :check_items_presence
    # カテゴリごとに人気商品をお気に入り数順で取得
    def popular_items
        items.left_joins(:favorite_items)
            .group(:id)
            .order('COUNT(favorite_items.id) DESC')
    end
    private
    def check_items_presence
        if items.exists?
        errors.add(:base, "このジャンルには商品が存在するため削除できません。")
        throw(:abort)
        end
    end

    
end
