# app/controllers/messages_controller.rb
class MessagesController < ApplicationController
    def create
      @room = Room.find(params[:room_id])
      @message = @room.messages.new(message_params)
      @message.user = current_user

    # バリデーションを追加
    if @message.content.blank? || @message.content.length > 500
        @message.errors.add(:content, "は空白にできません。また、500字以内で入力してください。")
    end
  
      if @message.save
        redirect_to room_path(@room), notice: '問い合わせ内容が送信されました'
      else
        render 'rooms/show'
      end
    end
  
    private
  
    def message_params
      params.require(:message).permit(:content)
    end
  end
  