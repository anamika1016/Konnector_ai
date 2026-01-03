# Seed data for the School Management System

# Admin
User.find_or_create_by!(email: 'admin@example.com') do |u|
  u.name = 'Super Admin'
  u.password = 'password'
  u.role = :admin
end

# School
school = School.find_or_create_by!(name: 'Konnector Academy') do |s|
  s.address = '123 Tech Lane'
  s.contact_number = '555-0123'
end

# School Admin
User.find_or_create_by!(email: 'school_admin@example.com') do |u|
  u.name = 'Jane Doe'
  u.password = 'password'
  u.role = :school_admin
  u.school = school
end

# Courses
rails_course = Course.find_or_create_by!(name: 'Ruby on Rails', school: school) do |c|
  c.description = 'Learn web development with Rails.'
end

# Batches
Batch.find_or_create_by!(name: 'Winter 2024', course: rails_course) do |b|
  b.start_date = Date.today
  b.end_date = Date.today + 3.months
end

# Students
User.find_or_create_by!(email: 'student@example.com') do |u|
  u.name = 'John Smith'
  u.password = 'password'
  u.role = :student
  u.school = school
end

puts "Seed data created successfully!"
