@echo off
rem Starts the small local server if it is not running, then opens the page.
netstat -an | findstr /c:"127.0.0.1:8765 " | findstr LISTENING >nul
if errorlevel 1 (
  start "Street View Compare" /min python -m http.server 8765 --bind 127.0.0.1 --directory "%~dp0."
  ping -n 3 127.0.0.1 >nul
)
start "" http://localhost:8765/
