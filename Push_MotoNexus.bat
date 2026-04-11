@echo off
SETLOCAL ENABLEDELAYEDEXPANSION

:: --- CONFIGURATION ---
:: Repository: MotoNexus | Fleet Operations Center
SET BRANCH=main

:: Set working directory to the script's current location
SET REPO_DIR=%~dp0
cd /d "%REPO_DIR%"

echo [SYSTEM] Initializing MotoNexus Cloud Sync...
echo [PATH] %REPO_DIR%

:: --- VERIFICATION ---
git status >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Directory is not a valid Git repository.
    echo [ACTION] Ensure this .bat is in your MotoNexus folder.
    timeout /t 5 >nul
    exit /b 1
)

:: --- TIMESTAMP GENERATION ---
:: Formats date/time for professional audit trails
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c-%%a-%%b)
for /f "tokens=1-2 delims=/: " %%a in ("%TIME%") do (set mytime=%%a:%%b)
SET COMMIT_MSG=MotoNexus System Update: %mydate% [%mytime%]

:: --- GIT PIPELINE ---
echo [LOG] Staging telemetry and schema changes...
git add .

echo [LOG] Committing to local ledger...
git commit -m "%COMMIT_MSG%"

echo [LOG] Pushing payload to origin/%BRANCH%...
git push origin %BRANCH%

:: --- ERROR HANDLING ---
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [CRITICAL] Sync failed. Check network or GitHub credentials.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] MotoNexus Cloud Sync Complete.
echo [STATUS] Deployment live at GitHub Pages.
timeout /t 3 >nul