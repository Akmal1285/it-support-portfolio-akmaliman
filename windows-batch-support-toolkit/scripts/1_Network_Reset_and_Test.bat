@echo off
title L1 Network Diagnostic & Reset Tool
echo ==========================================
echo   Running Network Cache Flush ^& Reset
echo ==========================================
ipconfig /flushdns
ipconfig /release
ipconfig /renew

echo.
echo [Testing Connectivity to Gateway & DNS...]
ping -n 4 8.8.8.8
echo.
echo Done. Please test browser connectivity.
pause