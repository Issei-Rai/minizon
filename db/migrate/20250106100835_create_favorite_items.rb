class CreateFavoriteItems < ActiveRecord::Migration[7.0]
  def change
    create_table :favorite_items do |t|
      t.references :user, null: false #外部キー
      t.references :item, null: false #外部キー
      t.timestamps
    end
  end
end
