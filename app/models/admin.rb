class Admin < ApplicationRecord
    has_secure_password
    before_validation :set_full_name
    has_many :entries
    has_many :rooms, through: :entries
    has_many :messages


    validates :family_name, 
        presence: true, 
        length: { maximum: 15 }
    validates :given_name, 
        presence: true, 
        length: { maximum: 15 }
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

    def set_full_name
        self.full_name = [family_name, given_name].compact.join(" ") if family_name.present? && given_name.present?
    end
end
