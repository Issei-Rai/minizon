class CreateReviews < ActiveRecord::Migration[7.0]
  def change
    create_table :reviews do |t|
      t.references :user, null: false
      t.references :item, null: false
      t.integer :rating #星
      t.string :content #コメント
      t.boolean :report , null: false, default: false #通報されているかどうか
      t.timestamps
    end
  end
end
