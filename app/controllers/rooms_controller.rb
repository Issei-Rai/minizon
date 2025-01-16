class RoomsController < ApplicationController
    before_action :login_required
  
    # ユーザー同士のチャットルーム一覧
    def index
      @rooms = current_user.rooms
    end
  
    # チャットルームの詳細
    def show
      @room = Room.find(params[:id])
      @messages = @room.messages
      @message = Message.new
    end
  
    # ユーザー検索
    def search
      @users = User.where('business_name LIKE ?', "%#{params[:query]}%").where.not(id: current_user.id)
    end
  
    # ユーザー同士のチャットを作成
    def create
      user2 = User.find(params[:user_id]) # チャット相手のユーザー
  
      # 既存のユーザー同士のルームを検索
      @room = Room.joins(:entries)
                  .where(admin_chat: false, entries: { user_id: [current_user.id, user2.id] })
                  .group(:id)
                  .having('COUNT(entries.user_id) = 2')
                  .first
  
      # 既存ルームがない場合、新規作成
      @room ||= Room.create_user_chat(current_user, user2)
  
      redirect_to @room # ルーム詳細へリダイレクト
    end
  
    # 管理者とのチャットを作成
    def create_admin_chat
      # 管理者チャットが既にあるかを確認
      @room = Room.joins(:entries)
                  .where(admin_chat: true, entries: { user_id: current_user.id })
                  .first
  
      # 既存の管理者チャットがない場合、新規作成
      @room ||= Room.create_admin_chat(current_user)
  
      redirect_to @room # 管理者チャットルームにリダイレクト
    end

  end
  