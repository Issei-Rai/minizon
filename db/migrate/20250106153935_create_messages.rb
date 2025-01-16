class CreateMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :messages do |t|
      t.text :content, null: false
      t.references :room, foreign_key: true, null: false
      t.references :user, foreign_key: true
      t.references :admin, foreign_key: true
      t.boolean :status, null: false, default: false #解決したらtrue
      t.timestamps
    end
  end
end
