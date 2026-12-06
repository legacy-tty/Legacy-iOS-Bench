@echo off
title Legacy iOS & Jailbreak Hardware Bench

:: Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not in your PATH.
    pause
    exit /b 1
)

:: Check if libimobiledevice tools (e.g., ideviceinfo) are available in PATH
where ideviceinfo >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] libimobiledevice tools not found in PATH.
    echo Make sure iTunes / Apple Mobile Device Support and libimobiledevice for Windows are installed.
    echo.
)

:: Create virtual environment if it doesn't exist
if not exist "venv" (
    echo [*] Creating Python virtual environment...
    python -m venv venv
)

:: Activate virtual environment and install dependencies
call venv\Scripts\activate.bat
if exist "requirements.txt" (
    echo [*] Installing/verifying dependencies...
    pip install -r requirements.txt --quiet
)

:: Launch the TUI
echo [*] Starting Legacy iOS Bench...
python ios_bench.py

pause
