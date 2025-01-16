class CreateRooms < ActiveRecord::Migration[7.0]
  def change
    create_table :rooms do |t|
      t.boolean :admin_chat, default: false, null: false
      t.timestamps
    end
  end
end
