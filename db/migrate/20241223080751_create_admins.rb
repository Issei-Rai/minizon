class CreateAdmins < ActiveRecord::Migration[7.0]
  def change
    create_table :admins do |t|
      t.string :full_name #本名
      t.string :family_name, null: false #姓
      t.string :given_name, null: false #名
      t.string :email,  null: false #メール
      t.string :password_digest #パスワード
      t.string :address, null:false #住所
      t.string :phonenumber, null: false #電話番号
      t.timestamps
    end
  end
end
