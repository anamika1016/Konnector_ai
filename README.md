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
