@echo off
cd /d "C:\VQPULA_BLACKBOX\AD-X_BLACK_ROCK\backend"
call ".venv\Scripts\activate.bat"
uvicorn app.main:app --host 127.0.0.1 --port 8001 >> "C:\VQPULA_BLACKBOX\AD-X_BLACK_ROCK\logs\server.log" 2>&1
