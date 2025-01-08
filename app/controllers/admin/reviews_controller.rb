class Admin::ReviewsController < Admin::Base
    # 通報されたレビューの一覧表示
    def index
        @reported_reviews = Review.where(report: true)
    end
  

    def destroy
        @review = Review.find(params[:id])
        @review.destroy
    
        # リダイレクト先をチェック
        if params[:redirect_to].present?
          redirect_to params[:redirect_to], notice: 'レビューが削除されました。'
        else
          redirect_to admin_reviews_path, notice: 'レビューが削除されました。'
        end
      end
end
