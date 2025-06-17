# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'


puts "🧹 Nettoyage de la base..."
Attendance.destroy_all
Event.destroy_all
User.destroy_all

puts "👤 Création de 10 utilisateurs..."
users = 10.times.map do
  User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    description: Faker::Lorem.sentence(word_count: 8),
    email: "#{Faker::Internet.username}@yopmail.com",
    password: "password123"
  )
end

puts "📅 Création de 5 événements..."
events = 5.times.map do
  Event.create!(
    title: Faker::Lorem.sentence(word_count: 3),
    start_date: Faker::Time.forward(days: 10, period: :evening),
    duration: [60, 90, 120, 150].sample,
    description: Faker::Lorem.paragraph,
    price: rand(5..50),
    location: Faker::Address.city,
    admin: users.sample
  )
end

puts "🎫 Création de participations (attendances)..."
20.times do
  Attendance.create!(
    user: users.sample,
    event: events.sample
  )
end

puts "✅ Seed terminé !"