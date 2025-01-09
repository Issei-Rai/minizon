class CreateCartItems < ActiveRecord::Migration[7.0]
  def change
    create_table :cart_items do |t|
      t.references :cart, null: false #外部キー
      t.references :item, null: false #外部キー
      t.integer :quantity, null: false, default: 1 # 数量
      t.integer :price, null: false, default: 0    # 小計

      t.timestamps
    end
  end
end
