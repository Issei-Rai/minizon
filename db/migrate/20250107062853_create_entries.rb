class CreateEntries < ActiveRecord::Migration[7.0]
  def change
    create_table :entries do |t|
      t.references :room, foreign_key: true, null: false
      t.references :user, foreign_key: true
      t.references :admin, foreign_key: true
      t.timestamps
    end
  end
end
