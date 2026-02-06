@echo off
setlocal EnableDelayedExpansion
title Open WebUI - Perplexity Theme
:: Runs from any folder: starts Docker (if needed), then starts or creates the themed container.
set DOCKER_WAIT=20
set DOCKER_POLL=5
set DOCKER_MAX=60

echo.
echo Open WebUI (Perplexity theme)
echo -----------------------------
echo.

:: Optional: start Docker Desktop if you want (edit path if needed)
set DOCKER_EXE=C:\Program Files\Docker\Docker\Docker Desktop.exe
if exist "%DOCKER_EXE%" (
    echo Starting Docker Desktop...
    start /min "" "%DOCKER_EXE%"
    echo Waiting for Docker... (up to %DOCKER_MAX%s)
    timeout /t %DOCKER_WAIT% >nul
    set /a ELAPSED=%DOCKER_WAIT%
    :poll
    docker info >nul 2>&1
    if !errorlevel! equ 0 goto :ready
    if !ELAPSED! geq %DOCKER_MAX% (
        echo Docker did not become ready. Start Docker manually, then run this again.
        pause
        exit /b 1
    )
    timeout /t %DOCKER_POLL% >nul
    set /a ELAPSED+=%DOCKER_POLL%
    goto :poll
)
:ready

echo Starting Open WebUI container...
docker start openwebui-perplexity 2>nul
if !errorlevel! neq 0 (
    echo Container not found. Creating it (run "docker build -t openwebui-perplexity ." in the theme folder first if needed).
    docker run -d -p 3000:8080 --add-host=host.docker.internal:host-gateway -v open-webui:/app/backend/data --name openwebui-perplexity --restart unless-stopped openwebui-perplexity
    if !errorlevel! neq 0 (
        echo Failed. Build the image first: cd path\to\openwebui-perplexity-theme ^& docker build -t openwebui-perplexity .
        pause
        exit /b 1
    )
)
echo.
echo Open http://localhost:3000 (hard refresh: Ctrl+Shift+R)
echo.
start "" "http://localhost:3000"
pause
