class Admin::MessagesController < Admin::Base

  def create
    @room = Room.find(params[:room_id])
    @message = @room.messages.new(message_params)
    @message.admin = current_admin # 管理者がメッセージを送信するため
    if @message.save
      redirect_to admin_room_path(@room) # 管理者用のルーム詳細にリダイレクト
    else
      render 'admin/rooms/show' # エラーハンドリング
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
