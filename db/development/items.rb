#商品の作成
items = [
  { name: '冷蔵庫', code: 'KA1234', stock: 5, description: '大型冷蔵庫', new: true, price: 50000, category_id: Category.find_by(name: '家電').id },
  { name: 'ソファ', code: 'FG5678', stock: 2, description: '快適なソファ', new: false, price: 20000, category_id: Category.find_by(name: '家具').id },
  { name: 'スニーカー', code: 'FA9012', stock: 10, description: 'ランニング用スニーカー', new: true, price: 8000, category_id: Category.find_by(name: 'ファッション').id },
  { name: 'チョコレート', code: 'FD3456', stock: 50, description: '高級チョコレート', new: true, price: 500, category_id: Category.find_by(name: '食品').id },
  { name: '積み木セット', code: 'TO7890', stock: 15, description: '木製積み木セット', new: true, price: 3000, category_id: Category.find_by(name: 'おもちゃ').id }
]
items2 = [
  { name: 'テレビ', code: 'KA5678', stock: 3, description: '4K対応テレビ', new: true, price: 70000, category_id: Category.find_by(name: '家電').id },
  { name: 'ダイニングテーブル', code: 'FG1234', stock: 5, description: '木製ダイニングテーブル', new: true, price: 30000, category_id: Category.find_by(name: '家具').id },
  { name: 'ジャケット', code: 'FA3456', stock: 20, description: 'レザージャケット', new: false, price: 15000, category_id: Category.find_by(name: 'ファッション').id },
  { name: 'ワイン', code: 'FD7890', stock: 30, description: 'フランス産ワイン', new: true, price: 2500, category_id: Category.find_by(name: '食品').id },
  { name: 'ロボット', code: 'TO1234', stock: 8, description: '動くロボット', new: false, price: 6000, category_id: Category.find_by(name: 'おもちゃ').id }
]

seller2 = User.find_by(business_name: "seller_example2")

seller = User.find_by(business_name: "seller_example")

items.each do |item|
  seller.items.create!(item)
end

items2.each do |item|
    seller2.items.create!(item)
end

filename = "Fridge.jpeg"
path = Rails.root.join(__dir__,filename)
m = Item.find_by!(name: '冷蔵庫')
File.open(path) do |f|
  image = m.images.build(alt_text: "冷蔵庫")
  image.data.attach(io: f, filename: filename, content_type: "image/jpeg")
  image.save!(validate: false)
end
