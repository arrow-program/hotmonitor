@echo off
setlocal
chcp 65001 >nul
set PYTHONUTF8=1

echo starting hotmonitor...
cd /d "%~dp0\source"

rem check if venv does not exist
if not exist "%~dp0\.venv\Scripts\python.exe" (
    echo.
    echo venv not found. 
    echo do create a venv with python v3.14
    echo.
    pause
    exit /b 1
)

if errorlevel 1 (
    echo.
    echo error has occurred.
    pause
)
