@echo off
title TerraPulse - Earth Observation ^& AI Investigator
cd /d "%~dp0"
echo =====================================================================
echo           STARTING TERRAPULSE SATELLITE INTELLIGENCE
echo =====================================================================
echo.
echo [1/2] Checking Python Environment...

set "VENV_PY="
if exist "%~dp0.venv\Scripts\python.exe" set "VENV_PY=%~dp0.venv\Scripts\python.exe"
if not defined VENV_PY if exist "%~dp0terra1\GeoAgent\.venv\Scripts\python.exe" set "VENV_PY=%~dp0terra1\GeoAgent\.venv\Scripts\python.exe"
if not defined VENV_PY if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" set "VENV_PY=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
if not defined VENV_PY set "VENV_PY=python"

echo Using Python: %VENV_PY%
echo [2/2] Launching Backend ^& Serving Interfaces on http://localhost:8000...
set "PYTHONPATH=%~dp0"

start "" "http://localhost:8000"

"%VENV_PY%" -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
pause
