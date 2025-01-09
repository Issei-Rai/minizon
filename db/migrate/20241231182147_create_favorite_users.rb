class CreateFavoriteUsers < ActiveRecord::Migration[7.0]
  def change
    create_table :favorite_users do |t|
      t.references :user, null: false #外部キー
      t.references :favorite_user, null: false #外部キー
      t.timestamps
    end
    add_index :favorite_users, [:user_id, :favorite_user_id], unique: true
  end
end
