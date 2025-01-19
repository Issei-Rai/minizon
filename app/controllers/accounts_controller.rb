class AccountsController < ApplicationController
    before_action :login_required, except: [:new, :create]
  
    def new
        @user = User.new
    end

    def create
        @user = User.new(params[:account])
        if @user.save
                # アカウント作成後、自動でログイン
          cookies.signed[:user_id] = { value: @user.id, expires: 1.hour.from_now }
          redirect_to appropriate_path(@user), notice: 'アカウントが作成され、ログインしました！'
        else
          render :new
        end
    end
    
    def show
      @user = current_user
    end
  
    def edit
      @user = current_user
    end
  
    def update
      @user = current_user
      if @user.update(params[:account])
        redirect_to account_path, notice: 'アカウント情報を更新しました。'
      else
        render :edit
      end
    end

    
    def destroy
      @user = current_user
      if @user.destroy
        redirect_to root_path, notice: "アカウントが削除されました。"
      else
        redirect_to account_path, alert: @user.errors.full_messages.to_sentence
      end
    end

    def chat
      @user = User.find(params[:id])
      @current_entry = Entry.where(user_id: current_user.id)
      @another_entry = Entry.where(user_id: @user.id)
      unless @user.id == current_user.id
        @current_entry.each do |current|
          @another_entry.each do |another|
            if current.room_id == another.room_id
              @is_room = true
              @room_id = current.room_id
            end
          end
        end
        unless @is_room
          @room = Room.new
          @entry = Entry.new
        end
      end
    end
    
    def appropriate_path(user)
      if user.status == 1
        root_path
      elsif user.status == 2
        seller_top_path
      else
        root_path
      end
    end

  end
  