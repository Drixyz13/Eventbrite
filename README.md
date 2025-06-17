# 📅 Eventbrite Clone – Rails App

Welcome to **Eventbrite Clone**, a Ruby on Rails project where users can create, view, and manage events. It features user authentication with Devise, a Bootstrap UI, and follows full MVC & RESTful architecture.

## 🚀 Features

- User sign up / login with **Devise**
- Event creation with:
  - Title, description, date, duration, price, and location
  - Automatic admin assignment
- Event list (homepage) with cards for all upcoming events
- Individual event details (show page)
- Responsive UI with **Bootstrap**
- Dynamic navbar (depending on authentication)

## 🔧 Tech Stack

- Ruby on Rails 8
- PostgreSQL
- Devise (authentication)
- Bootstrap 5 (frontend)

## 📂 Getting Started

### Install dependencies

```bash
bundle install
Setup database
bash
Copier
Modifier
rails db:create db:migrate db:seed
Run server
bash
Copier
Modifier
rails s
Access
Open your browser at http://localhost:3000

🤝 Contribution
This project is part of The Hacking Project curriculum – made with ❤️ by Matt

✅ To-do (Next Steps)
 Event registration system (Attendance)

 User profile editing

 Admin dashboard (bonus)

 Heroku deployment