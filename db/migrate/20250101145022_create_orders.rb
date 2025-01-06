class CreateOrders < ActiveRecord::Migration[7.0]
  def change
    create_table :orders do |t|
      t.references :user, null: false
      t.integer :quantity, null: false, default: 0    # 注文した商品の総数
      t.integer :total_price, null: false, default: 0    # 合計金額
      t.string :address
      t.string :new_address

      t.timestamps
    end
  end
end
