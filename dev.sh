#!/bin/bash

# Kill any existing node processes on development ports
echo "Clearing ports..."
for port in 5000 5001 5173 5174 5175; do
  lsof -ti :$port | xargs kill -9 2>/dev/null || true
done

sleep 2

echo "Starting development servers..."
echo "Backend: http://localhost:5000"
echo "Frontend: http://localhost:5173"

# Start backend with PORT env var
cd backend
PORT=5000 npm run dev &
BACKEND_PID=$!

# Wait for backend to start
sleep 3

# Start frontend
cd ../frontend
npm run dev &
FRONTEND_PID=$!

echo ""
echo "Backend PID: $BACKEND_PID"
echo "Frontend PID: $FRONTEND_PID"
echo ""
echo "Press Ctrl+C to stop both servers"

# Keep script running
wait
