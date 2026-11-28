@echo off
title SIDESA - Pelayanan Administrasi Surat Desa
cd /d "%~dp0"

echo ==========================================================
echo   SIDESA - Sistem Informasi Pelayanan Administrasi Surat Desa
echo ==========================================================
echo.

where node >nul 2>&1
if %ERRORLEVEL% equ 0 (
  echo [1/2] Membuka browser ke http://localhost:8080/index.html ...
  start "" http://localhost:8080/index.html
  echo [2/2] Menjalankan server SIDESA...
  echo (Biarkan jendela ini tetap terbuka selama menggunakan aplikasi)
  echo.
  node server.js
  pause
  exit /b
)

where powershell >nul 2>&1
if %ERRORLEVEL% equ 0 (
  echo [1/2] Membuka browser ke http://localhost:8080/index.html ...
  start "" http://localhost:8080/index.html
  echo [2/2] Menjalankan server SIDESA dengan PowerShell...
  echo (Biarkan jendela ini tetap terbuka selama menggunakan aplikasi)
  echo.
  powershell -ExecutionPolicy Bypass -File server.ps1
  pause
  exit /b
)

echo [Info] Membuka SIDESA langsung di browser...
start "" index.html
pause
