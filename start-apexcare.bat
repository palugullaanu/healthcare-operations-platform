
@echo off
setlocal

set "ROOT=%~dp0"
title ApexCare Launcher

echo.
echo ======================================
echo       Starting ApexCare Project
echo ======================================
echo.

echo Starting Docker backend services...
start "ApexCare Backend" /D "%ROOT%" cmd /k "docker compose up"

echo Waiting for backend startup...
timeout /t 20 /nobreak >nul

echo.
echo Starting frontend server...
start "ApexCare Frontend" /D "%ROOT%frontend" cmd /k "npx.cmd --yes http-server -p 5500"

echo Waiting for frontend startup...
timeout /t 8 /nobreak >nul

echo Opening ApexCare login page...
start "" "http://localhost:5500/index.html"

echo Opening Eureka dashboard...
start "" "http://localhost:8761"

echo.
echo ApexCare startup commands launched.
echo Do not close the backend or frontend windows.
echo.
pause
