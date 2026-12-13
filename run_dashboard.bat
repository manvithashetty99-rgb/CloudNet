@echo off
title Cloud Net - Log Anomaly Detection & Self-Healing Console
cd /d "%~dp0"
echo =====================================================================
echo  Launching Cloud Net Autonomous Self-Healing Dashboard
echo =====================================================================
echo.
echo Starting web server on http://localhost:8000 ...
python -m uvicorn backend.server:app --host 127.0.0.1 --port 8000
pause
