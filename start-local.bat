@echo off
title Frontend Portfolio - Local Server
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1" -OpenBrowser
if errorlevel 1 (
  echo.
  echo The portfolio server could not start. Read the error above, then press any key.
  pause >nul
)
