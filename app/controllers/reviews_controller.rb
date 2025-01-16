class ReviewsController < ApplicationController
    before_action :login_required, except: [:index]
    before_action :check_buyer, except: [:report, :index]

    def my_reviews
        @user = current_user
    end

    def index
        @item = Item.find(params[:item_id]) 
        @reviews = @item.reviews 
    end

    # レビュー投稿ページの表示
    def new
      @item = Item.find(params[:item_id])
      @review = Review.new
    end
  
    # レビュー投稿
    def create
      @item = Item.find(params[:item_id])
      @review = @item.reviews.new(review_params)
      @review.user = current_user
  
      if @review.save
        redirect_to item_path(@item), notice: 'レビューを投稿しました。'
      else
        render :new, alert: 'レビューの投稿に失敗しました。'
      end
    end

    def edit
        @review = Review.find(params[:id])
        @item = @review.item # 関連付けされた商品を取得
      end
  
    # レビューの編集・更新
    def update
      @review = Review.find(params[:id])
      if @review.user == current_user && @review.update(review_params)
        redirect_to item_path(@review.item), notice: 'レビューを更新しました。'
      else
        redirect_to item_path(@review.item), alert: 'レビューの更新に失敗しました。'
      end
    end
  
    # 通報機能
    def report
      @review = Review.find(params[:id])
  
      if @review.update(report: true)
        redirect_to item_path(@review.item), notice: 'レビューを通報しました。'
      else
        redirect_to item_path(@review.item), alert: '通報に失敗しました。'
      end
    end

    #レビューの削除
    def destroy
        @review = Review.find(params[:id])
        
        if @review.user == current_user  # 現在のユーザーが投稿したレビューか確認
          @review.destroy
          redirect_to item_path(@review.item), notice: 'レビューを削除しました。'
        else
          redirect_to item_path(@review.item), alert: 'レビューの削除に失敗しました。'
        end
    end
  
    private
  
    def review_params
      params.require(:review).permit(:rating, :content)
    end
  
    def check_buyer
      unless current_user.status == 1  # 購入者としてログインしているか確認
        redirect_to root_path, alert: '購入者としてログインしてください。'  # 購入者以外はリダイレクト
      end
    end
  end
  