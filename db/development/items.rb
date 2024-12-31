#商品の作成
items = [
  { name: '冷蔵庫', code: 'KA1234', stock: 5, description: '大型冷蔵庫', new: true, price: 50000, category_id: Category.find_by(name: '家電').id },
  { name: 'ソファ', code: 'FG5678', stock: 2, description: '快適なソファ', new: false, price: 20000, category_id: Category.find_by(name: '家具').id },
  { name: 'スニーカー', code: 'FA9012', stock: 10, description: 'ランニング用スニーカー', new: true, price: 8000, category_id: Category.find_by(name: 'ファッション').id },
  { name: 'チョコレート', code: 'FD3456', stock: 50, description: '高級チョコレート', new: true, price: 500, category_id: Category.find_by(name: '食品').id },
  { name: '積み木セット', code: 'TO7890', stock: 15, description: '木製積み木セット', new: true, price: 3000, category_id: Category.find_by(name: 'おもちゃ').id }
]

seller = User.find_by(business_name: "seller_example")

items.each do |item|
  seller.items.create!(item)
end