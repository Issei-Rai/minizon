# app/models/room.rb
class Room < ApplicationRecord
    has_many :entries, dependent: :destroy
    has_many :users, through: :entries
    has_many :messages, dependent: :destroy
    belongs_to :admin, optional: true
  
    # ユーザー同士のチャットを作成
    def self.create_user_chat(user1, user2)
      room = Room.create(admin_chat: false)
      room.entries.create(user: user1)
      room.entries.create(user: user2)
      room
    end
  
    # 管理者チャットを作成（ユーザー → 管理者）
    def self.create_admin_chat(user)
      room = Room.create(admin_chat: true)
      room.entries.create(user: user)
      room
    end
  
    # 管理者が特定のユーザーとチャットを開始
    def self.create_admin_user_chat(admin, user)
      room = Room.create(admin_chat: true)
      room.entries.create(user: user)
      room.entries.create(admin: admin)
      room
    end
  
    # 管理者宛ルームかどうかを判定
    def admin_room?
      admin_chat
    end
  
    # 名前を返す（管理者用とユーザー用で分岐）
    def partner_name(current_user, current_admin = nil)
      if current_admin
        # 管理者がアクセスした場合
        partner = users.first
        partner ? partner.business_name : "ユーザーが見つかりません"
      elsif admin_room?
        # ユーザーが管理者チャットを見ている場合
        "管理者"
      else
        # ユーザー同士のチャットの場合
        partner = users.where.not(id: current_user.id).first
        partner ? partner.business_name : "相手がいません"
      end
    end
  end
  