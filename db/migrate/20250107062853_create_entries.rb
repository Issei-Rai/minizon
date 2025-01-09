class CreateEntries < ActiveRecord::Migration[7.0]
  def change
    create_table :entries do |t|
      t.references :user, null: false #外部キー
      t.references :room, null: false #外部キー
      t.timestamps
    end
  end
end
