# SOFTWARE REQUIREMENTS & SYSTEM DESIGN SPECIFICATION (SRS)
## PPRKUT Todo Application (2026)

---

## 1. INTRODUCTION

### 1.1 Purpose
The purpose of this document is to define the functional requirements, non-functional requirements, and system design of the **PPRKUT** todo list application that enables users to plan, manage, and track tasks on a date-wise and month-wise basis with automatic saving and progress tracking.

---

### 1.2 Scope
The application provides:

- Month-wise calendar navigation (current year only)
- Day-wise todo management
- Automatic saving of todos
- Visual progress tracking
- Secure authentication using JWT and Google OAuth
- Versioned REST APIs for long-term maintainability

The system is designed as a web application using modern frontend and backend technologies.

---

### 1.3 Definitions, Acronyms, Abbreviations

| Term | Description |
|----|----|
| UI | User Interface |
| UX | User Experience |
| JWT | JSON Web Token |
| OAuth | Open Authorization |
| CRUD | Create, Read, Update, Delete |
| API | Application Programming Interface |

---

## 2. OVERALL DESCRIPTION

### 2.1 Product Perspective
The system is a single-page web application that follows a client-server architecture with versioned REST APIs.

- **Frontend:** React-based user interface  
- **Backend:** Express.js REST API (API versioning enabled)  
- **Database:** PostgreSQL relational database  

The application focuses on calendar-centric task planning rather than traditional list-based task management.

---

### 2.2 Product Functions
The system provides the following major functions:

- User authentication and authorization
- Month selection through a sidebar (12 months of current year)
- Calendar rendering (Monday to Sunday layout)
- Day-wise todo creation and tracking
- Automatic saving of todos
- Completion analytics and progress visualization

---

### 2.3 User Classes and Characteristics

| User Type | Description |
|---------|------------|
| Registered User | Can create, edit, delete, and track todos |
| OAuth User | Same privileges as registered users |

---

### 2.4 Operating Environment
- Web browsers (Chrome, Firefox, Edge)
- Desktop and laptop devices
- Active internet connectivity required

---

### 2.5 Design and Implementation Constraints
- Must support PostgreSQL relational database
- Authentication must be stateless
- UI must be responsive
- No manual save buttons are allowed
- API routes must follow versioning conventions

---

## 3. FUNCTIONAL REQUIREMENTS (FR)

### FR-1: User Authentication
- The system shall allow users to register using email and password.
- The system shall allow users to log in using Google OAuth.
- The system shall issue a JWT upon successful authentication.
- The system shall persist user sessions securely.

---

### FR-2: Sidebar Month Navigation
- The system shall display all 12 months of the current year in the sidebar.
- The system shall highlight the current month by default.
- The system shall allow selection of any month within the current year.
- The system shall close the sidebar after month selection.
- The system shall load todos only for the selected month.

---

### FR-3: Calendar View Rendering
- The system shall display a calendar grid with 7 columns (Monday to Sunday).
- The system shall dynamically calculate the number of rows (5 or 6) based on the month.
- The system shall visually distinguish the current date.

---

### FR-4: Date-Wise Todo Card
Each calendar cell shall display a todo card containing:

- The date (displayed at the top center)
- Completion percentage of todos (displayed at the top right)
- Number of completed todos
- Number of pending todos

If the todo list for a particular date is empty, a placeholder label such as **"Add todos"** shall be displayed.

---

### FR-5: Todo Editor Modal
- The system shall open a floating modal upon clicking a date card.
- The system shall display all todos associated with the selected date.
- The system shall allow users to add multiple todos.

---

### FR-6: Checkbox-Based Todo Items
- Each todo item shall have a checkbox indicating completion status.
- Users shall be able to toggle completion status.
- The UI shall update instantly using optimistic updates.

---

### FR-7: Automatic Saving
- The system shall automatically save todos when input text is non-empty.
- The system shall debounce save operations to reduce API calls.
- The system shall save data on input blur or checkbox toggle.
- No manual save button shall be provided.

---

### FR-8: Todo Deletion
- The system shall delete a todo item if its text is cleared.
- The system shall allow explicit deletion if required.

---

## 4. NON-FUNCTIONAL REQUIREMENTS (NFR)

### 4.1 Performance Requirements
- The system shall load only one month of data at a time.
- API response time shall be under 300 milliseconds for normal operations.
- UI interactions shall feel instantaneous with user feedback under 100 milliseconds.

---

### 4.2 Security Requirements
- Users shall access only their own todos.
- All API endpoints shall be protected by authentication.
- JWTs shall be securely stored using HTTP-only cookies.
- OAuth tokens shall be validated server-side.

---

### 4.3 Usability Requirements
- The system shall have an intuitive calendar-based UI.
- The system shall support keyboard navigation.
- The system shall minimize the number of actions required to complete tasks.

---

### 4.4 Reliability Requirements
- The system shall prevent data loss during navigation.
- Partial saves shall be supported.
- The system shall recover gracefully from network failures.

---

### 4.5 Scalability Requirements
- The system shall support multiple concurrent users.
- The database shall scale horizontally if required.
- API versioning shall allow backward compatibility.

---

## 5. SYSTEM ARCHITECTURE

### 5.1 Architectural Style
- Client-Server Architecture
- RESTful API design
- API Versioning using URI-based versioning (`/api/v1`)

---

### 5.2 Frontend Architecture
- Component-based architecture
- State management using Redux Toolkit
- UI components built using Shadcn UI
- Animations handled using Framer Motion

---

### 5.3 Backend Architecture
- Express.js REST API
- API routing organized under `/api/v1`
- Prisma ORM for database abstraction
- JWT-based authentication
- OAuth integration with Google

---

## 6. DATA DESIGN

### 6.1 Database Schema Overview

#### User
- user_id (PK)
- username
- email
- password
- first_name
- last_name
- created_at

#### TodoDay
- todo_id (PK)
- user_id (FK)
- date (YYYY-MM-DD)
- completion_percentage

#### TodoItem
- item_id (PK)
- todo_day_id (FK)
- text
- is_completed
- updated_at

---

### 6.2 Relationships
- One User → Many TodoDays
- One TodoDay → Many TodoItems

---

## 7. API SPECIFICATION (Versioned)

### Base Path
- `/api/v1`

### Authentication APIs
- POST `/api/v1/auth/login`
- POST `/api/v1/auth/signup`
- POST `/api/v1/auth/google`

### Calendar APIs
- GET `/api/v1/calendar?month=YYYY-MM`

### Todo APIs
- GET `/api/v1/todos?date=YYYY-MM-DD`
- POST `/api/v1/todos`
- PATCH `/api/v1/todos/:id`
- DELETE `/api/v1/todos/:id`

---

## 8. USER INTERFACE DESIGN

### 8.1 Login Screen
- Email and password login
- Google sign-in button

---

### 8.2 Calendar Screen
- Sidebar month selector (current year only)
- Calendar grid layout
- Date cards with progress indicators

---

### 8.3 Todo Modal
- Floating overlay modal
- Checkbox-based todo list
- Automatic save behavior

---

## 9. ASSUMPTIONS AND DEPENDENCIES
- Users have internet access
- Browsers support modern JavaScript
- Google OAuth services are available
- System time is used to determine the current year

---

## 10. FUTURE ENHANCEMENTS
- Monthly analytics dashboard
- Carry-forward of unfinished todos
- Priority tagging
- Offline support
- Notifications and reminders
- Introduction of `/api/v2` for future feature expansion

---

## 11. CONCLUSION
This document defines a complete Software Requirements and System Design Specification for the **PPRKUT** calendar-based todo application. The system is designed with API versioning, year-scoped planning, and scalable architecture to ensure long-term maintainability, usability, and real-world deployment readiness.
