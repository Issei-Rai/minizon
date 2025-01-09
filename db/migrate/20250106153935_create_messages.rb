class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.references :user, null: false #外部キー
      t.references :item #外部キー
      t.references :room, null: false #外部キー
      t.string :subject #件名
      t.string :message, null: false #内容
      t.boolean :status, null: false, default: false #解決したらtrue
      t.timestamps
    end
  end
end
