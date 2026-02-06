@echo off
setlocal EnableDelayedExpansion
title Publish to GitHub
echo.
echo ========================================
echo   Open WebUI Perplexity Theme
echo   Prepare repo and get push commands
echo ========================================
echo.

where git >nul 2>&1
if errorlevel 1 (
    echo Git is not installed or not in PATH.
    echo Install from: https://git-scm.com/download/win
    echo Then run this script again.
    pause
    exit /b 1
)

cd /d "%~dp0"

if not exist .git (
    echo [1/2] Initializing Git repo and making first commit...
    git init
    git add .
    git commit -m "Initial commit: Perplexity-style theme for Open WebUI"
    echo.
    echo First commit done.
) else (
    echo Git repo already exists. Adding any new changes...
    git add .
    git status
    set /p DOCOMMIT="Commit these changes? (y/n): "
    if /i "!DOCOMMIT!"=="y" (
        set /p MSG="Commit message (or press Enter for default): "
        if "!MSG!"=="" set MSG=Update theme and docs
        git commit -m "!MSG!"
    )
)
echo.
echo ========================================
echo   NEXT STEPS (you do these once)
echo ========================================
echo.
echo 1. Open: https://github.com/new
echo.
echo 2. Repository name: openwebui-perplexity-theme
echo    (or any name you like)
echo.
echo 3. Description: Perplexity-style theme for Open WebUI
echo.
echo 4. Choose PUBLIC. Do NOT add a README or .gitignore.
echo    Click "Create repository".
echo.
echo 5. On the new repo page, copy YOUR GitHub username.
echo    Then in THIS folder open PowerShell and run:
echo.
echo    git remote add origin https://github.com/YOUR_USERNAME/openwebui-perplexity-theme.git
echo    git push -u origin main
echo.
echo    Replace YOUR_USERNAME with your real GitHub username.
echo    If Git asks for login, use a Personal Access Token as password.
echo    Create one: GitHub ^> Settings ^> Developer settings ^> Personal access tokens
echo.
echo 6. Add topics on the repo page: open-webui, theme, perplexity, docker
echo.
echo ========================================
pause
