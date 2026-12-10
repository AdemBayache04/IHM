@echo off
cd /d "%~dp0"
where npm >nul 2>&1 || (echo Install Node.js 22 or newer from https://nodejs.org/ first. & pause & exit /b 1)
if not exist node_modules (call npm install || (pause & exit /b 1))
call npm run dev
pause
