class Review < ApplicationRecord
    belongs_to :user
    belongs_to :item
    validates :rating, numericality: { only_integer: true, allow_nil: true, in: 1..5 }
    validates :content, length: { maximum: 500 }, allow_nil: true
    validate :rating_or_content_present
  
    private
  
    def rating_or_content_present
      if rating.nil? && content.blank?
        errors.add(:base, "星またはコメントのいずれかを入力してください。")
      end
    end
  

end
