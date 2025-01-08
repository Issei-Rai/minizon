class CreateFavoriteItems < ActiveRecord::Migration[7.0]
  def change
    create_table :favorite_items do |t|
      t.references :user, null: false
      t.references :item, null: false
      t.timestamps
    end
  end
end
