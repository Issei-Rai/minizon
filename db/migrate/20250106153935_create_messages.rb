class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.references :user, null: false
      t.references :item
      t.references :room, null: false
      t.string :subject
      t.string :message, null: false
      t.boolean :status, null: false, default: false #解決したらtrue
      t.timestamps
    end
  end
end
