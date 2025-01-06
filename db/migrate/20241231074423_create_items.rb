class CreateItems < ActiveRecord::Migration[7.0]
  def change
    create_table :items do |t|
      t.references :user, null: false #外部キー
      t.references :category, null: false #外部キー
      t.string :name, null: false #商品名
      t.string :code  #型番
      t.integer :stock, null: false, default: 1 #在庫数
      t.string :description #商品説明
      t.boolean :new, null: false #新品かどうか
      t.integer :status, null: false, default: 1 #出品状態 1:出品中 2:出品停止 
      t.integer :price, null: false #商品価格（税込み）
      t.timestamps
    end
  end
end
