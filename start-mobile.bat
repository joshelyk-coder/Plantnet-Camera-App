@echo off
setlocal
cd /d "%~dp0mobile"

where node >nul 2>nul
if not %errorlevel%==0 (
  echo Node.js was not found. Ask IT for Node.js, or run Expo from another machine.
  pause
  exit /b 1
)

if not exist "node_modules" (
  npm install
)

npx.cmd expo start --lan --clear

