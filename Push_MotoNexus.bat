@echo off
SETLOCAL ENABLEDELAYEDEXPANSION

:: --- CONFIGURATION ---
SET REPO_DIR=%~dp0
cd /d "%REPO_DIR%"

echo [SYSTEM] Initializing MotoNexus Cloud Sync...

:: --- BRANCH DETECTION ---
:: Automatically detects if you are on 'main' or 'master'
for /f "tokens=*" %%i in ('git rev-parse --abbrev-ref HEAD') do set CURRENT_BRANCH=%%i

echo [LOG] Detected active branch: %CURRENT_BRANCH%

:: --- GIT PIPELINE ---
echo [LOG] Staging telemetry and schema changes...
git add .

:: Check for changes before committing
git diff --cached --quiet
if %ERRORLEVEL% NEQ 0 (
    for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c-%%a-%%b)
    for /f "tokens=1-2 delims=/: " %%a in ("%TIME%") do (set mytime=%%a:%%b)
    SET COMMIT_MSG=MotoNexus System Update: !mydate! [!mytime!]
    
    git commit -m "!COMMIT_MSG!"
    if %ERRORLEVEL% NEQ 0 (
        echo [CRITICAL] Commit failed.
        pause
        exit /b 1
    )
    echo [LOG] Committing payload...
) else (
    echo [INFO] No changes detected. Proceeding to sync check...
)

echo [LOG] Pushing to origin/%CURRENT_BRANCH%...
git push origin %CURRENT_BRANCH%

:: --- ERROR HANDLING ---
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [CRITICAL] Sync failed. 
    echo [CHECK] 1. Remote URL exists? 2. Branch name matches? 3. Network?
    pause
    exit /b 1
)

echo.
echo [SUCCESS] MotoNexus Cloud Sync Complete.
timeout /t 3 >nul