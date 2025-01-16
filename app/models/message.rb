class Message < ApplicationRecord
    belongs_to :room
    belongs_to :user, optional: true
    belongs_to :admin, optional: true
    # バリデーションを追加
    validates :content, presence: { message: "メッセージを入力してください" }, length: { maximum: 499, message: "500文字未満で入力してください" }
  end