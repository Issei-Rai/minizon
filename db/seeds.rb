# db/seeds.rb
table_names = %w(users categories items admin review)
table_names.each do |table_name|
  path = Rails.root.join("db/", "development", table_name + ".rb")
  if File.exist?(path)
    puts "Creating #{table_name}..."
    require path
  else
    puts "No seed file found for #{table_name} in development."
  end
end
