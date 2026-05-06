categories = ['Network Issue', 'Hardware Problem', 'Software Bug', 'Billing', 'Other']
categories.each { |c| Category.find_or_create_by!(name: c) }

User.find_or_create_by!(email: 'admin@example.com') do |u|
  u.password = 'password123'
  u.password_confirmation = 'password123'
  u.role = 'admin'
end

User.find_or_create_by!(email: 'user@example.com') do |u|
  u.password = 'password123'
  u.password_confirmation = 'password123'
  u.role = 'user'
end

puts "Seeded successfully!"
