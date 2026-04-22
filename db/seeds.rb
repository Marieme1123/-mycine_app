# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Nettoyage de la base..."
Movie.destroy_all

puts "Création de 10 films aléatoires..."
10.times do
  Movie.create!(
    name: Faker::Movie.title,
    year: rand(1950..2024),
    genre: ["Action", "Comédie", "Drame", "Sci-Fi", "Horreur"].sample,
    synopsis: Faker::Movie.quote,
    director: Faker::Name.name,
    mycine_rating: rand(1.0..5.0).round(1),
    already_seen: [true, false].sample,
    my_rating: rand(1..5)
  )
end
puts "Terminé ! 10 films créés."