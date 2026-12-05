@echo off
title L1 Print Spooler Reset Utility
echo ==========================================
echo   Restarting Windows Print Spooler
echo ==========================================
net stop Print Spooler
echo Clearing stuck print jobs...
del /Q /F /S "%systemroot%\System32\spool\PRINTERS\*.*"
net start Print Spooler

echo.
echo Print Spooler restarted successfully.
pause