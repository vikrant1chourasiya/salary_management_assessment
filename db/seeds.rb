# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

first_names = File.readlines("first_names.all.txt").map(&:strip)
last_names = File.readlines("last_names.all.txt").map(&:strip)

employees = []

10000.times do
  employees << {
    first_name: first_names.sample,
    last_name: last_names.sample,
    job_title: ["Engineer", "Manager", "HR"].sample,
    country: ["India", "USA", "UK"].sample,
    salary: rand(30000..150000),
    created_at: Time.now,
    updated_at: Time.now
  }
end

Employee.insert_all(employees)