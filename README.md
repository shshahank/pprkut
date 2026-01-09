# PPRKUT 🗓️
### A Calendar-Based Todo Application (2026)

PPRKUT is a modern, calendar-centric todo application inspired by the song
*Papercut* by Linkin Park.

Unlike traditional list-based todo apps, PPRKUT organizes tasks by
**date and month**, allowing users to plan ahead within the current year
and track daily productivity with minimal friction.


============================================================
🏗️ TECH STACK
============================================================

Frontend
- React
- Tailwind CSS
- Shadcn UI
- Redux Toolkit
- Framer Motion

Backend
- Node.js
- Express.js
- PostgreSQL
- Prisma ORM
- JWT Authentication
- Google OAuth


============================================================
🗄️ DATABASE DESIGN (HIGH LEVEL)
============================================================

User Table
- user_id (PK)
- username
- email
- password
- first_name
- last_name
- created_at

TodoDay Table
- todo_id (PK)
- user_id (FK)
- date (YYYY-MM-DD)
- completion_percentage

TodoItem Table
- item_id (PK)
- todo_day_id (FK)
- text
- is_completed
- updated_at

Relationships
- One User → Many TodoDays
- One TodoDay → Many TodoItems


============================================================
🔌 API OVERVIEW (VERSIONED)
============================================================

Base Path
- /api/v1

Authentication
- POST /api/v1/auth/signup
- POST /api/v1/auth/login
- POST /api/v1/auth/google

Calendar
- GET /api/v1/calendar?month=YYYY-MM

Todos
- GET /api/v1/todos?date=YYYY-MM-DD
- POST /api/v1/todos
- PATCH /api/v1/todos/:id
- DELETE /api/v1/todos/:id


============================================================
🛡️ SECURITY
============================================================

- JWT stored using HTTP-only cookies
- All protected routes require authentication
- Server-side validation of user ownership
- OAuth token verification handled on backend
- API versioning for backward compatibility


============================================================
📈 FUTURE ENHANCEMENTS
============================================================

- Monthly productivity analytics
- Carry-forward unfinished todos
- Priority levels for todos
- Offline-first support
- Notifications and reminders
- Dark / Light mode
- API v2 for extended features


============================================================
📌 WHY PPRKUT?
============================================================

PPRKUT is not just a todo app — it is a **time-aware productivity system**
designed to:

- Encourage daily and monthly planning
- Provide clear visual progress tracking
- Reduce friction with automatic saving
- Scale cleanly with real-world usage patterns

This project demonstrates real-world skills in:
- State management
- Calendar logic
- UX-focused design
- Secure authentication
- Scalable backend architecture


============================================================
📄 LICENSE
============================================================

This project is built for educational and portfolio purposes.


============================================================
✨ AUTHOR
============================================================

Built by **Shashank Khot**

Title inspired by *Papercut* — Linkin Park

Follow me:
- GitHub   : https://github.com/shshahank
- LinkedIn : https://www.linkedin.com/in/shshahank
- Twitter  : https://twitter.com/shshahank_khot


============================================================
END OF README
============================================================
