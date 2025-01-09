class CreateRooms < ActiveRecord::Migration[7.0]
  def change
    create_table :rooms do |t|
      t.references :message #外部キー
      t.timestamps
    end
  end
end
