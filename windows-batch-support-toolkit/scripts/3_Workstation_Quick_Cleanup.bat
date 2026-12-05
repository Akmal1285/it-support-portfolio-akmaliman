@echo off
title L1 Workstation Quick Cleanup & Audit
echo ==========================================
echo   Clearing Temporary User Files
echo ==========================================
del /Q /F /S "%TEMP%\*.*" >nul 2>&1

echo.
echo ==========================================
echo   System Summary for Ticket Logging
echo ==========================================
hostname
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"Total Physical Memory"
wmic bios get serialnumber
echo.
pause