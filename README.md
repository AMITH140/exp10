# Visual Study Planner (MERN)

A polished full-stack study planner built with MongoDB, Express, React, and Node.js. It includes a responsive Tailwind UI, charts, task board, calendar view, analytics, JWT auth, and optional Google OAuth.

## Structure

- `backend/` — Express server, MongoDB models, authentication, task and analytics API.
- `frontend/` — Vite React app with Tailwind CSS, Recharts, React Big Calendar, and drag-and-drop task management.

## Setup

1. Create a `.env` file inside `backend/` based on `.env.example`.
2. Install backend dependencies:
   ```bash
   cd endterm/backend
   npm install
   ```
3. Install frontend dependencies:
   ```bash
   cd ../frontend
   npm install
   ```
4. Seed demo data (optional):
   ```bash
   cd ../backend
   npm run seed
   ```
5. Start the backend server:
   ```bash
   npm run dev
   ```
6. Start the frontend app:
   ```bash
   cd ../frontend
   npm run dev
   ```

## Features

- JWT authentication with email/password
- Optional Google OAuth support
- Task CRUD with Kanban drag-and-drop
- Interactive charts for progress and productivity
- Calendar timeline for study sessions
- Dark/light mode toggle and polished glassmorphism UI
- Built for mobile-first responsiveness

## Demo user

After seeding, login with:

- Email: `student@demo.com`
- Password: `Study2026!`

## Notes

- The frontend proxy is configured in `frontend/vite.config.js` to redirect `/api` to the backend.
- If you want Google OAuth, add `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, and `GOOGLE_CALLBACK_URL` to `backend/.env`.
