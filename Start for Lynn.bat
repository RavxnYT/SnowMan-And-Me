@echo off
title For Lynn (close this window when you are done)
cd /d "%~dp0"
echo Opening the page. Keep this window open while you watch it.
start "" /b cmd /c "ping -n 2 127.0.0.1 >nul & start http://localhost:4173"
python -m http.server 4173 --bind 127.0.0.1 2>nul || py -m http.server 4173 --bind 127.0.0.1
