@echo off
cd /d "%~dp0"
start "P4rkour4fun Server" cmd /k "node server.js --dev"
timeout /t 3 /nobreak >nul
start "" "http://localhost:3000/"
exit
