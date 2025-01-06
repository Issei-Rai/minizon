class CreateOrderItems < ActiveRecord::Migration[7.0]
  def change
    create_table :order_items do |t|
      t.references :item, null: false
      t.references :order, null: false
      t.integer :quantity, null: false, default: 1 # 数量
      t.integer :price, null: false, default: 0    # 小計
      t.integer :delivery, null: false, default: 1 #(1:"配送準備中" 2:"配送完了" 3:"配送キャンセル" 4:"返品中" 5:"返品完了")

      t.timestamps
    end
  end
end
