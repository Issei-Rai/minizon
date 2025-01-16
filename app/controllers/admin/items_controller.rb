class Admin::ItemsController < Admin::Base
    def index
        @items = Item.all
    end

    def toggle_status
            @item = Item.find(params[:id])
            @item.update(status: @item.status == 1 ? 2 : 1)
            redirect_to admin_items_path, notice: '商品ステータスを変更しました。'
    end

    def destroy
        @item = Item.find(params[:id])
        @item.destroy
        redirect_to admin_items_path, notice: "商品を削除しました。"
    end
  
end