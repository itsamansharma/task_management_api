# Task Management API

A production-style Task Management API built with Ruby on Rails 8 and PostgreSQL.

## Features
- **User Authentication:** JWT based secure signup, login, and logout.
- **Projects Management:** Users can manage their own projects.
- **Tasks Management:** Tasks belong to projects. Includes title, description, status (enum), and due_date.
- **Filtering & Searching:** Filter tasks by status, search by title.
- **Pagination:** Supported via `kaminari` for lists of projects and tasks (append `?page=1` to GET requests).
- **API Documentation:** Integrated Swagger UI (`/api-docs`).

## Setup Instructions

### Prerequisites
Make sure you have the following installed on your system before proceeding:
- **Ruby** (v3.2 or higher)
- **Ruby on Rails** (v8.1.3 or higher)
- **PostgreSQL** (Running and accessible)
- **Bundler**

### Installation & Step-by-Step Setup

Follow these steps to get the project up and running on your local machine:

**Step 1: Clone the Repository**
Open your terminal, clone the repository to your local machine, and navigate into the project directory:
```bash
git clone <your-repository-url>
cd "task management system"
```

**Step 2: Install Dependencies**
Run bundler to install all the required Ruby gems for the application:
```bash
bundle install
```

**Step 3: Setup the Database**
Create the PostgreSQL databases and run the migrations to generate the required schema:
```bash
rails db:create
rails db:migrate
```

**Step 4: Seed the Database (Optional but Recommended)**
Populate the database with mock users, projects, and tasks to easily test the APIs:
```bash
rails db:seed
```
*(This will generate 10 named users with the password `password123`, 10 projects, and 10 tasks).*

**Step 5: Start the Rails Server**
Boot up the local development server:
```bash
rails server
```
The API is now running locally at `http://localhost:3000`.

**Step 6: Explore the API Documentation**
Open your web browser and navigate to the built-in Swagger UI to explore and test all available endpoints:
👉 **http://localhost:3000/api-docs**
