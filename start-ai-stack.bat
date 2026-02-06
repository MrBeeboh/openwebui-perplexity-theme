@echo off
setlocal EnableDelayedExpansion
title AI Stack Control Center - Perplexity Theme
color 0A
:: --- EXAMPLE: Full local stack (Docker + Open WebUI + ComfyUI + LM Studio) ---
:: Edit the paths below to match YOUR machine. Most users should use start-openwebui-theme.bat instead.
:: --- CONFIGURATION ---
set FALCON_MODEL=falcon-h1r-7b
set COMFYUI_STARTUP_WAIT=15
set DOCKER_STARTUP_WAIT=30
set DOCKER_POLL_INTERVAL=5
set DOCKER_MAX_WAIT=120
set THEME_PATH=C:\CURSOR\openwebui-perplexity-theme
set LMS_CLI=lms
:: ---------------------
echo ========================================
echo AI Stack Control Center v2.5 - Perplexity Theme
echo ========================================
echo.
echo [1/6] Theme: %THEME_PATH%
if not exist "%THEME_PATH%\custom.css" (echo ^> WARNING: custom.css not found) else (echo ^> OK)
echo.
echo [2/6] Docker...
echo ^> Starting Docker Desktop (minimized)
start /min "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
echo ^> Waiting %DOCKER_STARTUP_WAIT%s initial, then polling until Docker API responds (max %DOCKER_MAX_WAIT%s)...
timeout /t %DOCKER_STARTUP_WAIT% >nul
set /a DOCKER_ELAPSED=%DOCKER_STARTUP_WAIT%
:docker_poll
docker info >nul 2>&1
if !errorlevel! equ 0 (
    echo ^> Docker ready after !DOCKER_ELAPSED!s
    goto :docker_ok
)
if !DOCKER_ELAPSED! geq %DOCKER_MAX_WAIT% (
    echo ^> ERROR: Docker did not become ready in %DOCKER_MAX_WAIT%s. Start Docker manually, wait for it to be ready, then run this script again.
    goto :skip_webui
)
timeout /t %DOCKER_POLL_INTERVAL% >nul
set /a DOCKER_ELAPSED+=%DOCKER_POLL_INTERVAL%
goto :docker_poll
:docker_ok
echo.
echo [3/6] Open WebUI (Perplexity theme)...
docker start openwebui-perplexity 2>nul
if !errorlevel! equ 0 (
    echo ^> Container started
) else (
    echo ^> Creating container...
    docker run -d -p 3000:8080 --add-host=host.docker.internal:host-gateway -v open-webui:/app/backend/data --name openwebui-perplexity --restart unless-stopped openwebui-perplexity
    if !errorlevel! neq 0 (
        echo ^> ERROR: docker run failed. If "image not found", run: cd %THEME_PATH% ^& docker build -t openwebui-perplexity .
    ) else (
        echo ^> Container created and started
    )
)
:skip_webui
echo.
echo [4/6] ComfyUI...
cd /d "C:\ComfyUI_Portable\ComfyUI_windows_portable"
start "ComfyUI-RTX4070" /min .\python_embeded\python.exe -s ComfyUI\main.py --windows-standalone-build --listen 0.0.0.0 --port 8188 --disable-auto-launch
timeout /t %COMFYUI_STARTUP_WAIT% >nul
echo ^> OK
echo.
echo [5/6] LM Studio...
start "LM-Studio" %LMS_CLI% server
timeout /t 2 >nul
echo ^> OK
echo.
echo [6/6] Browser...
start "" "http://localhost:3000"
echo.
echo ========================================
echo Open WebUI: http://localhost:3000
echo ========================================
echo.
echo Theme update: cd %THEME_PATH% ^& docker build -t openwebui-perplexity . ^& docker stop openwebui-perplexity ^& docker rm openwebui-perplexity ^& run this script again
echo.
pause
