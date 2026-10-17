@echo off
title Setup Flutter - Praktikum Pemrograman Multiplatform
set "ROOT=%~dp0"
echo Menyiapkan Flutter untuk Praktikum Pemrograman Multiplatform...
powershell -NoProfile -ExecutionPolicy Bypass -File "%ROOT%00_Setup\setup_flutter.ps1"
echo.
pause
