# db/seeds.rb

# 一般ユーザーの作成
user = User.create!(
  full_name: '一般 ユーザー',
  business_name: 'user_example',
  family_name: '一般',
  given_name: 'ユーザー',
  email: 'user@minizon.com',
  password: 'minizon!',
  password_confirmation: 'minizon!',
  address: '東京都',
  phonenumber: '09012345678',
  status: 1  # 購入者
)

# 管理者ユーザーの作成
admin = Admin.create!(
  full_name: '管理者 太郎',
  family_name: '管理者',
  given_name: '太郎',
  email: 'admin@minizon.com',
  password: 'minizon!',
  password_confirmation: 'minizon!',
  address: '東京都港区',
  phonenumber: '09012345678'
)
