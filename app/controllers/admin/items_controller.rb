class Admin::ItemsController < Admin::Base
    

    # 商品一覧
    def index
        @items = Item.all
    end


  # 商品のステータス変更（出品停止/再出品）
  def toggle_status
        @item = Item.find(params[:id])
        # 出品中の場合は出品停止に変更、出品停止中の場合は再出品に変更
        @item.update(status: @item.status == 1 ? 2 : 1)
        
        # ステータス変更後に商品一覧ページへリダイレクト
        redirect_to admin_items_path, notice: '商品ステータスを変更しました。'
  end

  
end