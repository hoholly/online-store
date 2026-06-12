# Clear existing data in the right order to avoid foreign key issues
Cartitem.destroy_all
Review.destroy_all
Order.destroy_all
Cart.destroy_all
Product.destroy_all
User.destroy_all

puts "Cleared existing data..."

# Create users
admin = User.create!(
  name: "Admin",
  email: "admin@store.com",
  password: "password",
  password_confirmation: "password",
  admin: true
)

alice = User.create!(
  name: "Alice",
  email: "alice@example.com",
  password: "password",
  password_confirmation: "password"
)

bob = User.create!(
  name: "Bob",
  email: "bob@example.com",
  password: "password",
  password_confirmation: "password"
)

carol = User.create!(
  name: "Carol",
  email: "carol@example.com",
  password: "password",
  password_confirmation: "password"
)

puts "Created #{User.count} users!"

images_path = Rails.root.join("app/assets/images")

ruby_gem = Product.new(name: "Ruby", price: 999.99, description: "Born deep in the earth over millions of years (so yes, some assembly required), ruby is the gemstone for people who looked at red and said \"more.\" Technically a corundum — which sounds like a problem you'd have at work — but don't let that fool you: rubies have graced the crowns of kings, the fingers of lovers, and the fever dreams of anyone who's ever browsed a jewelry website at 2am.\n\nRated 9 on the Mohs hardness scale, making it nearly indestructible, much like your desire to own one.")
ruby_gem.image.attach(io: File.open(images_path.join("ruby.jpg")), filename: "ruby.jpg", content_type: "image/jpeg")
ruby_gem.save!

pawmo = Product.new(name: "Pawmo", price: 49.99, description: "Pawmo (Japanese: パモット Pamot) is a dual-type Electric/Fighting Pokémon introduced in Generation IX.\n\nWhen its group is attacked, Pawmo is the first to leap into battle, defeating enemies with a fighting technique that utilizes electric shocks.")
pawmo.image.attach(io: File.open(images_path.join("pawmo.JPG")), filename: "pawmo.JPG", content_type: "image/jpeg")
pawmo.save!

earl_chick = Product.new(name: "The Adorable Earl Chick", price: 24.99, description: "Meet the Earl. 🐥\nHe did not ask to be this chubby. He did not ask to be this cute. And yet — here he is. Round as a dumpling, fluffy as a cloud, important as a nobleman, and twice as pompous.\n\nThe Earl Chick waddles into every room like he owns it, which he does, because look at him.\n\nFeatures include:\n🐔 Premium chubby silhouette (built-in, cannot be removed)\n👑 Noble energy despite being, technically, a small bird\n🍑 Exceptionally squeezable (do not squeeze the Earl, he is royalty)\n💛 Soft yellow exterior with maximum floof density\n😤 Resting face that says \"I don't care\"")
earl_chick.image.attach(io: File.open(images_path.join("chick.png")), filename: "chick.png", content_type: "image/png")
earl_chick.save!

robo = Product.new(name: "Bedtime Stories with Robo", price: 19.99, description: "The ancient technology that has been putting humans to sleep for thousands of years, now available in convenient story form.\n\nYou know that feeling when your brain absolutely refuses to stop thinking about that embarrassing thing you said in 2014? Bedtime Stories with Robo fixes that. Replace your 3am anxiety spiral with dragons, sleepy clouds, and characters who always, always live happily ever after.\n\n🌙 Suitable for:\nChildren who won't sleep\nAdults who also won't sleep\nThe Earl Chick, after a long day of waddling")
robo.image.attach(io: File.open(images_path.join("robo.JPG")), filename: "robo.JPG", content_type: "image/jpeg")
robo.save!

puts "Created #{Product.count} products!"

# Create reviews
Review.create!(user: alice, product: ruby_gem, rating: 5, comment: "Absolutely stunning! Worth every penny.")
Review.create!(user: bob, product: ruby_gem, rating: 4, comment: "Beautiful gem, arrived safely. Very happy!")
Review.create!(user: carol, product: pawmo, rating: 5, comment: "My favourite Pokémon! So cute and powerful.")
Review.create!(user: alice, product: pawmo, rating: 4, comment: "Great addition to my collection!")
Review.create!(user: bob, product: earl_chick, rating: 5, comment: "The Earl has taken over my desk. I am at peace.")
Review.create!(user: carol, product: earl_chick, rating: 5, comment: "10/10 would let the Earl run my meetings.")
Review.create!(user: alice, product: robo, rating: 4, comment: "Finally fell asleep before 2am. Life changing.")
Review.create!(user: bob, product: robo, rating: 5, comment: "Robo told me a story about a sleepy dragon and I was out in 5 minutes.")

puts "Created #{Review.count} reviews!"

# Create orders — each needs a temporary cart since cartitems require a cart
order1 = Order.create!(name: "Alice Smith", email: "alice@example.com", address: "123 Main St, Auckland", paytype: "Card", user: alice)
cart1 = Cart.create!(user: alice)
Cartitem.create!(product: ruby_gem, quantity: 1, order_id: order1.id, cart: cart1)
Cartitem.create!(product: robo, quantity: 1, order_id: order1.id, cart: cart1)

order2 = Order.create!(name: "Bob Jones", email: "bob@example.com", address: "456 Queen St, Wellington", paytype: "PayPal", user: bob)
cart2 = Cart.create!(user: bob)
Cartitem.create!(product: pawmo, quantity: 2, order_id: order2.id, cart: cart2)
Cartitem.create!(product: earl_chick, quantity: 1, order_id: order2.id, cart: cart2)

order3 = Order.create!(name: "Carol White", email: "carol@example.com", address: "789 King St, Christchurch", paytype: "Apple Pay", user: carol)
cart3 = Cart.create!(user: carol)
Cartitem.create!(product: earl_chick, quantity: 1, order_id: order3.id, cart: cart3)
Cartitem.create!(product: robo, quantity: 2, order_id: order3.id, cart: cart3)

puts "Created #{Order.count} orders!"
puts "Seeding complete!"
puts ""
puts "Admin login:  admin@store.com / password"
puts "User logins:  alice@example.com / password"
puts "              bob@example.com / password"
puts "              carol@example.com / password"
