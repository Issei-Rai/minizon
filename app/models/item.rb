class Item < ApplicationRecord
    has_many :images, class_name:"ItemImage"
    has_one_attached :item_picture
    attribute :new_item_picture
    attribute :remove_item_picture, :boolean


    belongs_to :user
    belongs_to :category
    has_many :cart_items, dependent: :destroy
    has_many :carts, through: :cart_items
    has_many :order_items, dependent: :destroy
    has_many :orders, through: :order_items
    has_many :reviews, dependent: :destroy
    has_many :favorite_items
    has_many :favorite_items_users, through: :favorite_items, source: :user

    validates :name, presence: true, length: { maximum: 50 }
    validates :code, length: { maximum: 30 }, allow_blank: true
    validates :stock, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 99 }
    validates :price, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 100_000_000 }
    validates :description, length: { maximum: 500 }, allow_blank: true
    validates :new, inclusion: { in: [true, false] }
    validates :status, presence: true, inclusion: { in: [1, 2] }


    # お気に入り数順でソートするスコープ
    scope :order_by_favorites, -> {
        left_joins(:favorite_items)
        .group(:id)
        .order('COUNT(favorite_items.id) DESC')
    }



    validate if: :new_item_picture do
        if new_item_picture.respond_to?(:content_type)
            unless new_item_picture.content_type.in?(ALLOWED_CONTENT_TYPES)
                errors.add(:new_item_picture, :invalid_image_type)
            end
        else
            errors.add(:new_item_picture, :invalid)
        end
    end

    before_save do
        if new_item_picture
            self.item_picture = new_item_picture
        elsif item_picture.blank?
            no_image_path = Rails.root.join('app', 'assets', 'images', 'noimage.jpg')
            self.item_picture.attach(io: File.open(no_image_path), filename: 'noimage.jpg')
        else
            # remove_item_pictureがtrueの場合、既存の画像を削除
            self.item_picture.purge if remove_item_picture
        end
    end
      # 画像が削除されてnilになった場合にnoimage.jpgを設定
    before_save :set_noimage_if_deleted

    private

    def set_noimage_if_deleted
        if remove_item_picture && !new_item_picture
          # 画像削除時にnoimage.jpgを設定
          self.item_picture.attach(io: File.open(Rails.root.join('app', 'assets', 'images', 'noimage.jpg')), filename: 'noimage.jpg', content_type: 'image/jpeg')
        end
      end

end
