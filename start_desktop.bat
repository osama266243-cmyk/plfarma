@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Project environment is missing. Install dependencies from requirements.txt first.
  pause
  exit /b 1
)
".venv\Scripts\python.exe" run_desktop.py
if errorlevel 1 pause
