# Todo List Application (Ruby on Rails)

This is a Todo List application built by using Ruby on Rails.  
The project follows the MVC architecture

# Features

- User authentication (Sign up, Login, Logout)
- Create, update, and delete personal tasks
- Secure access using user sessions
- Task sharing with other users

## Tech Stack

- Ruby on Rails
- SQLite (Development database)
- Devise gem (Authentication)
- HTML + ERB (Views)
- CSS (Basic styling)

## Database Structure

The application uses three main tables:

### 1. Users
- Handles authentication using Devise
- A user can own multiple tasks
- A user can receive shared tasks

### 2. Tasks
- Stores todo items
- Each task belongs to a single user
- Tasks can be shared with other users

### 3. TaskShares
- Join table for task sharing
- Implements many-to-many relationship between users and tasks
- Ensures shared users get read-only access


## Database Relationships

- User → Tasks : One-to-Many (ownership)
- Users ↔ Tasks : Many-to-Many (sharing via task_shares)
- TaskShares acts as the join table


## Project Architecture (MVC)

### Model
- User
- Task
- TaskShare

### Controller
- TasksController (CRUD operations)
- TaskSharesController (Task sharing logic)

### View
- Forms for login, signup, and tasks
- Task listing for owned and shared tasks


## How Task Sharing Works

- Task owner enters the email of another registered user
- A record is created in the task_shares table
- Shared user can view the task but cannot edit or delete it
- Ownership always remains with the original user

