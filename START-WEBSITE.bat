@echo off
setlocal
cd /d "%~dp0"

REM Preferred: serve the folder locally so videos and assets load consistently.
where py >nul 2>nul
if %errorlevel%==0 (
  start "Iconic Fitness local server" cmd /k "cd /d "%~dp0" && py -m http.server 5500"
  timeout /t 2 /nobreak >nul
  start "" http://127.0.0.1:5500/
  exit /b 0
)

where python >nul 2>nul
if %errorlevel%==0 (
  start "Iconic Fitness local server" cmd /k "cd /d "%~dp0" && python -m http.server 5500"
  timeout /t 2 /nobreak >nul
  start "" http://127.0.0.1:5500/
  exit /b 0
)

REM Fallback: open the static website directly if Python is not installed.
start "" "%~dp0index.html"
echo Opened directly in your default browser. For best video playback, install Python 3 and run this file again.
pause
