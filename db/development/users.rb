family = ["山田", "佐藤", "鈴木", "田中", "伊藤", "渡辺", "高橋", "山本", "中村", "小林"]
given = ["太郎", "花子", "一郎", "春子", "健一", "次郎", "三郎", "秋子", "夏子", "冬子"]

10.times do |i|
    if i == 0 || i == 1 || i == 2
        status_value = 2
    else
        status_value = 1
    end
    User.create!(
        full_name: "#{family[i]} #{given[i]}",
        family_name: family[i],
        given_name: given[i],
        business_name: "#{family[i]}ストア",
        email: "user#{i}@example.com",
        password: "minizon!",
        password_confirmation: "minizon!",
        address: "東京都新宿区#{i}-#{i}-#{i}",
        phonenumber: "0901111#{i}#{i}#{i}",
        status: status_value
    )
end
# 一般ユーザーの作成
user = User.create!(
  full_name: '専修 太郎',
  business_name: 'buyer',
  family_name: '専修',
  given_name: '太郎',
  email: 'buyer@minizon.com',
  password: 'minizon!',
  password_confirmation: 'minizon!',
  address: '〒214-0033 神奈川県川崎市多摩区東三田２丁目１−１',
  phonenumber: '09012345678',
  status: 1  # 購入者
)

# 出品者ユーザーの作成
seller = User.create!(
  full_name: '出品者 太郎',
  business_name: 'seller',
  family_name: '出品者',
  given_name: '太郎',
  email: 'seller@minizon.com',
  password: 'minizon!',
  password_confirmation: 'minizon!',
  address: '〒163-8001 東京都新宿区西新宿２丁目８−１',
  phonenumber: '09087654321',
  status: 2  # 出品者
)

seller = User.create!(
  full_name: '出品者 次郎',
  business_name: 'seller2',
  family_name: '出品者',
  given_name: '次郎',
  email: 'seller2@minizon.com',
  password: 'minizon!',
  password_confirmation: 'minizon!',
  address: '〒100-8929 東京都千代田区霞が関２丁目１−１',
  phonenumber: '09087654321',
  status: 2  # 出品者
)

seller = User.create!(
  full_name: '神田 太郎',
  business_name: 'seller3',
  family_name: '神田',
  given_name: '太郎',
  email: 'seller3@minizon.com',
  password: 'minizon!',
  password_confirmation: 'minizon!',
  address: '〒101-8425 東京都千代田区神田神保町３丁目８',
  phonenumber: '09087654321',
  status: 2  # 出品者
)
