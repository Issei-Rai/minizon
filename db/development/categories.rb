# カテゴリーの作成
categories = [
  { name: '家電' },
  { name: '家具' },
  { name: 'ファッション' },
  { name: '食品' },
  { name: 'おもちゃ' }
]

categories.each do |category|
  Category.find_or_create_by!(category)
end