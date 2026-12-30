@echo off
title AgriSathi Launcher
set "ROOT=%~dp0"

echo Starting AgriSathi...

REM Start Backend (FastAPI on port 8000)
if exist "%ROOT%backend\.venv\Scripts\python.exe" (
    start "AgriSathi Backend (Port 8000)" /D "%ROOT%backend" cmd /k ".venv\Scripts\python.exe -m uvicorn app.main:app --reload --port 8000"
) else (
    start "AgriSathi Backend (Port 8000)" /D "%ROOT%backend" cmd /k "python -m uvicorn app.main:app --reload --port 8000"
)

REM Start Frontend (Vite on port 5173)
start "AgriSathi Frontend (Port 5173)" /D "%ROOT%frontend" cmd /k "npm run dev"

REM Wait a few seconds for servers to start, then open the browser
timeout /t 4 /nobreak >nul
start "" "http://localhost:5173"

echo AgriSathi is starting! Keep the Backend and Frontend windows open while using the app.
