@echo off
cd /d "%~dp0"
echo Starting NeuralCare Server & Tunnel...

REM Kill existing processes on port 3000
for /F "tokens=5" %%a in ('netstat -ano ^| findstr :3000 ^| findstr LISTENING') do (
    taskkill /F /PID %%a 2>nul
)

REM Start server in background
start /B node server.js > server.log 2>&1
timeout /t 3 /nobreak >nul

REM Start cloudflared tunnel in background  
start /B npx cloudflared tunnel --url http://localhost:3000 > tunnel.log 2>&1

echo.
echo NeuralCare is running!
echo Check tunnel.log for your public URL
echo.
echo Press any key to exit (server will stop)...
pause >nul
