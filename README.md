# School Management System

A Ruby on Rails application for managing schools, courses, batches, and students with role-based access control.

## Requirements

- Ruby 3.x
- Rails 8.x
- PostgreSQL

## Setup

1. Install dependencies:
   ```bash
   bundle install
   ```
2. Setup database:
   ```bash
   rails db:setup
   ```
3. Run seeds:
   ```bash
   rails db:seed
   ```
4. Start the server:
   ```bash
   rails s
   ```

## User Roles & Credentials

**Password for all seeded users: `password`**

- **Admin**: `admin@example.com`
- **School Admin**: `school_admin@example.com`
- **Student**: `student@example.com`

## Features

### Admin
- Create and manage Schools.
- Create SchoolAdmin users associated with specific schools.

### School Admin
- Update school profile.
- Create and manage Courses.
- Create and manage Batches.
- Manage enrollment requests (Approve/Deny).

### Student
- Request to enroll in any batch.
- View classmates in approved batches.
- Progress monitoring (via enrollment status).

## API Documentation

All API endpoints are under `/api/v1/`.

- `GET /api/v1/schools`
- `GET /api/v1/courses`
- `GET /api/v1/batches`
- `GET /api/v1/enrollments`

## Testing

Run tests with:
```bash
bundle exec rspec
```

## Database Schema & Associations

### Models & Relationships

- **School**: Has many Users, Courses, Batches (through Courses)
- **User**: Belongs to School (optional), Has many Enrollments, Batches (through Enrollments). Roles: admin, school_admin, student
- **Course**: Belongs to School, Has many Batches
- **Batch**: Belongs to Course, Has many Enrollments, Students (through Enrollments)
- **Enrollment**: Belongs to User, Batch. Status: pending, approved, denied

### Schema Details

See `db/schema.rb` for full database structure.

## Step-by-Step Creation Process

This application was built following these steps:

1. **Initialize Rails App**:
   ```bash
   rails new konnector_ai --database=postgresql
   cd konnector_ai
   ```

2. **Add Devise for Authentication**:
   ```bash
   bundle add devise
   rails generate devise:install
   rails generate devise User
   ```

3. **Create School Model**:
   ```bash
   rails generate model School name:string address:text contact_number:string
   ```

4. **Update User Model for Roles and School Association**:
   - Add role enum and school_id to User migration
   - Update User model with associations and validations

5. **Create Course Model**:
   ```bash
   rails generate model Course name:string description:text school:references
   ```

6. **Create Batch Model**:
   ```bash
   rails generate model Batch name:string start_date:date end_date:date course:references
   ```

7. **Create Enrollment Model**:
   ```bash
   rails generate model Enrollment user:references batch:references status:integer
   ```

8. **Run Migrations**:
   ```bash
   rails db:migrate
   ```

9. **Add Associations and Validations to Models**:
   - School: has_many :users, :courses, :batches (through :courses)
   - User: belongs_to :school (optional), has_many :enrollments, :batches (through :enrollments), enum :role
   - Course: belongs_to :school, has_many :batches
   - Batch: belongs_to :course, has_many :enrollments, :students (through :enrollments, source: :user)
   - Enrollment: belongs_to :user, :batch, enum :status, validates uniqueness

10. **Add Pundit for Authorization**:
    ```bash
    bundle add pundit
    rails generate pundit:install
    ```

11. **Create Policies**:
    - ApplicationPolicy
    - SchoolPolicy
    - CoursePolicy
    - BatchPolicy
    - EnrollmentPolicy

12. **Generate Controllers**:
    - SchoolsController
    - CoursesController
    - BatchesController
    - EnrollmentsController
    - DashboardController
    - API controllers under api/v1/

13. **Add Routes**:
    - resources :schools
    - resources :courses
    - resources :batches
    - resources :enrollments
    - API routes under namespace :api, :v1

14. **Create Views and Helpers**:
    - ERB templates for each controller
    - Helpers for formatting

15. **Add Seeds**:
    - Create sample schools, users, courses, batches, enrollments

16. **Add Testing**:
    - RSpec specs for models, controllers, policies, helpers

17. **Configure Application**:
    - Devise configuration
    - Pundit in ApplicationController
    - CORS for API if needed

This step-by-step process ensures a structured build of the application with proper MVC architecture, authentication, authorization, and testing.
