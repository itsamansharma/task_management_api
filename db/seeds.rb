puts "Clearing existing data..."
Task.delete_all if Task.any?
Project.delete_all if Project.any?
User.delete_all if User.any?

#users sample data
puts "Creating Users..."
u1 = User.create!(name:"Aman", email: "aman@example.com", password: "password123", password_confirmation: "password123")
u2 = User.create!(name:"Deepak", email: "deepak@example.com", password: "password123", password_confirmation: "password123")
u3 = User.create!(name:"Kashish", email: "kashish@example.com", password: "password123", password_confirmation: "password123")
u4 = User.create!(name:"Pratik", email: "pratik@example.com", password: "password123", password_confirmation: "password123")
u5 = User.create!(name:"Rahul", email: "rahul@example.com", password: "password123", password_confirmation: "password123")
u6 = User.create!(name:"Sneha", email: "sneha@example.com", password: "password123", password_confirmation: "password123")
u7 = User.create!(name:"Priya", email: "priya@example.com", password: "password123", password_confirmation: "password123")
u8 = User.create!(name:"Vikas", email: "vikas@example.com", password: "password123", password_confirmation: "password123")
u9 = User.create!(name:"Rohit", email: "rohit@example.com", password: "password123", password_confirmation: "password123")
u10 = User.create!(name:"Neha", email: "neha@example.com", password: "password123", password_confirmation: "password123")

#projects sample data

puts "Creating Projects..."
p1 = Project.create!(name: "Website Redesign", description: "Revamping the corporate website for better UX.", user: u1)
p2 = Project.create!(name: "Mobile App MVP", description: "Initial release of our cross-platform mobile application.", user: u2)
p3 = Project.create!(name: "Data Migration", description: "Moving legacy database to PostgreSQL.", user: u3)
p4 = Project.create!(name: "Payment Gateway Integration", description: "Integrating Stripe for seamless checkout.", user: u4)
p5 = Project.create!(name: "Marketing Analytics Dashboard", description: "Internal tool to track campaign metrics.", user: u5)
p6 = Project.create!(name: "Customer Portal", description: "Self-service portal for existing clients.", user: u6)
p7 = Project.create!(name: "Server Infrastructure Upgrade", description: "Migrating to AWS and setting up Kubernetes.", user: u7)
p8 = Project.create!(name: "Q3 Feature Roadmap", description: "Developing requested features for quarter 3.", user: u8)
p9 = Project.create!(name: "Security Audit Fixes", description: "Patching vulnerabilities found in recent audit.", user: u9)
p10 = Project.create!(name: "API Rate Limiting System", description: "Implementing robust rate limits for public API.", user: u10)

#tasks sample data

puts "Creating Tasks..."
Task.create!(title: "Design new homepage layout", description: "Create Figma wireframes for the homepage.", status: "completed", due_date: 2.days.ago, project: p1)
Task.create!(title: "Setup React Native environment", description: "Initialize Expo and configure routing.", status: "in_progress", due_date: 3.days.from_now, project: p2)
Task.create!(title: "Export legacy MySQL data", description: "Write scripts to export all legacy tables to CSV.", status: "pending", due_date: 5.days.from_now, project: p3)
Task.create!(title: "Create Stripe webhook endpoints", description: "Listen for successful payment events.", status: "pending", due_date: 10.days.from_now, project: p4)
Task.create!(title: "Build bar charts for traffic", description: "Use Chart.js to visualize daily traffic.", status: "in_progress", due_date: 1.day.from_now, project: p5)
Task.create!(title: "Implement user authentication", description: "Add JWT based login for the portal.", status: "completed", due_date: 1.week.ago, project: p6)
Task.create!(title: "Provision EKS cluster", description: "Write Terraform scripts for Kubernetes.", status: "in_progress", due_date: 2.days.from_now, project: p7)
Task.create!(title: "Add dark mode support", description: "Update Tailwind config and toggle switch.", status: "pending", due_date: 2.weeks.from_now, project: p8)
Task.create!(title: "Update vulnerable packages", description: "Run npm audit and update dependencies.", status: "completed", due_date: 3.days.ago, project: p9)
Task.create!(title: "Setup Redis cache", description: "Configure Redis for tracking API limits.", status: "pending", due_date: 4.days.from_now, project: p10)

puts "Seeding completed successfully!"
puts "Created #{User.count} users."
puts "Created #{Project.count} projects."
puts "Created #{Task.count} tasks."
