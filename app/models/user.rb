class User < ApplicationRecord
    has_secure_password
    before_destroy :check_deletable_status
    before_validation :set_full_name


    has_many :favorite_users
    has_many :favorites, through: :favorite_users, source: :favorite_user
    has_many :favorite_items
    has_many :favorite_items_items, through: :favorite_items, source: :item
    has_one :cart
    has_many :items, dependent: :destroy
    has_many :orders
    has_many :order_items, through: :orders
    has_many :reviews, dependent: :destroy
    #問い合わせ
    has_many :entries
    has_many :rooms, through: :entries
    has_many :messages
  
   

    validates :family_name, 
        presence: true, 
        length: { maximum: 15 }
    validates :given_name, 
        presence: true, 
        length: { maximum: 15 }
    validates :business_name, presence: true,
        length: { minimum: 2, maximum: 15, allow_blank: true},
        uniqueness: true
    validates :email, email: { allow_blank: true },
        presence: true, 
        uniqueness: true
    validates :address, 
        presence: true, 
        length: { maximum: 50 }
    validates :phonenumber,
        presence: true, 
        format: { with: /\A[\d\-]+\z/, message: "は半角数字とハイフンのみ使用できます" ,allow_blank: true},
        length: { in: 8..20 ,allow_blank: true}
    attr_accessor :current_password
    validates :password, 
        presence: { if: :current_password }, 
        length: { in: 8..16, allow_blank: true }, 
        format: { with: /\A[a-zA-Z0-9!#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?`~]+\z/, message: 'は半角英数字と記号のみ使用できます', allow_blank: true }






    private
  
    def check_deletable_status
      if status == 1  # 購入者の場合
        if order_items.where(delivery: [1, 2]).exists?
          errors.add(:base, "未配送または配送中の商品があるため、アカウントを削除できません。")
          throw(:abort)  # 削除を中止
        end
      elsif status == 2  # 出品者の場合
        if items.joins(:order_items).where(order_items: { delivery: [1, 2] }).exists?
          errors.add(:base, "未配送または配送中の商品があるため、アカウントを削除できません。")
          throw(:abort)  # 削除を中止
        end
      end
    end
    private
    def set_full_name
        self.full_name = [family_name, given_name].compact.join(" ") if family_name.present? && given_name.present?
    end
end
