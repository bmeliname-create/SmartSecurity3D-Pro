@echo off
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 local.py
) else (
  python local.py
)
if errorlevel 1 echo Xatolik. Python o'rnatilganini tekshiring: https://www.python.org/downloads/
pause
