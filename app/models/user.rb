class User < ApplicationRecord
    has_secure_password
    before_validation :set_full_name


    has_many :favorite_users
    has_many :favorites, through: :favorite_users, source: :favorite_user
    has_many :favorite_items
    has_many :favorite_items_items, through: :favorite_items, source: :item
    has_many :items, dependent: :destroy
    has_one :cart
    has_many :orders
    has_many :reviews, dependent: :destroy
    has_many :entries, dependent: :destroy
    has_many :rooms, through: :entries
    has_many :messages, dependent: :destroy

    validates :business_name,
        presence: true,
        length: { minimum: 2, maximum: 20, allow_blank: true },
        uniqueness: { case_sensitive: false }
    validates :family_name, presence: true
    validates :given_name, presence: true
    validates :email, presence: true, uniqueness: { scope: :status, message: "この会員種別では既に登録されています" }
    validates :phonenumber, presence: true
    validates :address, presence: true
    attr_accessor :current_password
    validates :password, presence: {if: :current_password }




    private

    def set_full_name
        self.full_name = [family_name, given_name].compact.join(" ") if family_name.present? && given_name.present?
    end
end
