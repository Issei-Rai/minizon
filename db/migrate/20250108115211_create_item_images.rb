class CreateItemImages < ActiveRecord::Migration[7.0]
  def change
    create_table :item_images do |t|
      t.references :item #外部キー
      t.string :alt_text, null: false, default: "" #代替テキスト
      t.integer :position #表示位置
      t.timestamps
    end
  end
end
