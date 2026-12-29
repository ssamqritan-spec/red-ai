@echo off
rem Start AD-X on this computer only: http://127.0.0.1:8000
cd /d "%~dp0"
if not exist .venv py -m venv .venv || goto :fail
.venv\Scripts\python -m pip install -q -r requirements.txt || goto :fail
if not exist .env copy .env.example .env >nul
.venv\Scripts\python -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --workers 1
exit /b
:fail
echo Setup failed. Check that Python 3.10 or newer is installed.
pause
