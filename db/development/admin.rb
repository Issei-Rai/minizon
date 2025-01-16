# 管理者ユーザーの作成
5.times do |i|
  Admin.create!(
      full_name: "管理者#{i + 1}号",
      family_name: "管理者",
      given_name: "#{i + 1}号",
      email: "admin#{i + 1}@minizon.com",
      password: "minizon!",
      password_confirmation: "minizon!",
      address: "東京都新宿区#{i}-#{i}-#{i}",
      phonenumber: "0901111#{i}#{i}#{i}",
  )
end
admin = Admin.create!(
  full_name: '管理者 太郎',
  family_name: '管理者',
  given_name: '太郎',
  email: 'admin@minizon.com',
  password: 'minizon!',
  password_confirmation: 'minizon!',
  address: '東京都千代田区千代田１−１',
  phonenumber: '09012345678'
)
