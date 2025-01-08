class MessagesController < ApplicationController
    before_action :login_required
    
    # メッセージ送信
    def create
      @room = Room.find(params[:room_id])
      @message = @room.messages.new(message_params)
      @message.user = current_user
      if @message.save
        redirect_to room_path(@room)
      else
        render 'rooms/show'
      end
    end
  
    # 解決済みフラグの更新
    def update
      @message = Message.find(params[:id])
      if @message.update(status: params[:status])
        redirect_to room_path(@message.room)
      else
        render 'rooms/show'
      end
    end
  
    private
  
    def message_params
      params.require(:message).permit(:content)
    end
  end
  