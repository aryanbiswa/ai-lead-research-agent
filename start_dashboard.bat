@echo off
setlocal
rem Double-click to start Wilmarcs Lead Desk. Keep this window open while you use it.
cd /d "%~dp0"

set "PY="
if exist ".venv\Scripts\python.exe" (
    set "PY=.venv\Scripts\python.exe"
) else (
    where python >nul 2>&1
    if not errorlevel 1 (
        set "PY=python"
    ) else (
        where py >nul 2>&1
        if not errorlevel 1 set "PY=py -3"
    )
)

if "%PY%"=="" (
    echo Python 3 was not found.
    echo Install Python from https://www.python.org/downloads/ and check "Add python.exe to PATH".
    pause
    exit /b 1
)

%PY% -c "import flask, requests, bs4, trafilatura, ddgs, openpyxl, dotenv, pypdf, rapidfuzz" >nul 2>&1
if errorlevel 1 (
    echo Setting up virtual environment and installing dependencies...
    if not exist ".venv\Scripts\python.exe" (
        %PY% -m venv .venv
        if errorlevel 1 (
            echo Failed to create .venv.
            pause
            exit /b 1
        )
    )
    set "PY=.venv\Scripts\python.exe"
    .venv\Scripts\python.exe -m pip install --upgrade pip >nul
    .venv\Scripts\python.exe -m pip install -r requirements.txt
    if errorlevel 1 (
        echo Failed to install dependencies from requirements.txt.
        pause
        exit /b 1
    )
)

if not exist ".env" (
    if exist ".env.example" copy /y ".env.example" ".env" >nul
)

echo Starting Wilmarcs Lead Desk... Your browser will open automatically.
echo Keep this window open while using the app. Press Ctrl+C to stop.
echo.
%PY% app.py --open

echo.
echo Wilmarcs Lead Desk stopped. If there is an error above, send it over.
pause
