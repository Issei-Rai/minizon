class CreateOrderItems < ActiveRecord::Migration[7.0]
  def change
    create_table :order_items do |t|
      t.references :item, null: false #外部キー
      t.references :order, null: false #外部キー
      t.integer :quantity, null: false, default: 1 # 数量
      t.integer :price, null: false, default: 0    # 小計
      t.integer :delivery, null: false, default: 1 #(1:"未配送" 2:"配送中" 3:"配送完了" 4:"キャンセル" 5:"返品中" 6:"返品完了")

      t.timestamps
    end
  end
end
