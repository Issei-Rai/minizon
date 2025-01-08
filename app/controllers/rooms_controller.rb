class RoomsController < ApplicationController
    before_action :login_required
  
    # 問い合わせ管理（ユーザーが行った問い合わせ一覧を表示）
    def index
        @user_rooms = current_user.rooms.includes(:entries)  # ユーザーが参加しているルームを取得
      end
  
    # ユーザーへの問い合わせ作成
    def create
        @room = Room.new
        # messagesパラメータからsubjectとmessageを受け取る
        @message = @room.messages.build(user: current_user, subject: params[:messages][:subject], message: params[:messages][:message]) # messageフィールドを使用
      
        if params[:entry_user_id].present?  # 他のユーザーへの問い合わせ
          entry = Entry.create(user_id: params[:entry_user_id], room_id: @room.id)
        else  # 管理者への問い合わせ
          entry = Entry.create(user_id: Admin.first.id, room_id: @room.id)  # 管理者のユーザーID
        end
      
        if @room.save
          redirect_to room_path(@room), notice: '問い合わせが作成されました'
        else
          render :new
        end
    end
      
  
    # 問い合わせ詳細（チャットの履歴）
    def show
      @room = Room.find(params[:id])
      @messages = @room.messages
      @message = @room.messages.build
    end
  
    # ユーザー検索フォーム
    def search_user
      if params[:business_name].present?
        @searched_user = User.find_by(business_name: params[:business_name])
      end
    end
  end
  