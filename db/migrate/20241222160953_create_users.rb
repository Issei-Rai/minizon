class CreateUsers < ActiveRecord::Migration[7.0]
  def change
    create_table :users do |t|
      t.string :full_name #本名
      t.string :business_name,  null: false #ユーザー名
      t.string :family_name, null: false #姓
      t.string :given_name, null: false #名
      t.string :email,  null: false #メール
      t.string :password_digest #パスワード
      t.string :address, null:false #住所
      t.string :phonenumber, null: false #電話番号
      t.integer :status, null: false, default: 1 #会員状態(購入者:1 出品者:2)
      t.timestamps
    end
    add_index :users, [:email, :status], unique: true
  end
end
