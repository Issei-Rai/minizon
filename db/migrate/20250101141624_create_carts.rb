class CreateCarts < ActiveRecord::Migration[7.0]
  def change
    create_table :carts do |t|
      t.references :user, null: false #外部キー
      t.integer :price, null: false, default: 0 # 合計金額
      t.timestamps
    end
  end
end
