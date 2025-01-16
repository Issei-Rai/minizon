# app/controllers/admin/rooms_controller.rb
class Admin::RoomsController < Admin::Base
  before_action :login_required

  # 管理者用チャット一覧
  def index
    @rooms = Room.where(admin_chat: true)
  end

  # 管理者用チャット詳細
  def show
    @room = Room.find(params[:id])
    @messages = @room.messages
    @message = Message.new
  end

  # ユーザー検索（管理者がユーザーを検索してチャットを開始）
  def search
    @users = User.where('business_name LIKE ?', "%#{params[:query]}%")
  end

# 管理者がユーザー宛チャットを作成
def create_user_chat
  user = User.find(params[:user_id]) # チャット対象ユーザー

  # 現在の管理者 (current_admin) とユーザーに関連する既存のチャットルームを検索
  @room = Room.joins(:entries)
              .where(admin_chat: true)
              .where(entries: { user_id: user.id })
              .first

  # 既存ルームがない場合、新規作成
  @room ||= Room.create_admin_user_chat(current_admin, user)

  redirect_to admin_room_path(@room)
end


end
