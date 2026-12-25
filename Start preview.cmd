@echo off
title Isaiah Ortiz site preview
cd /d "%~dp0"
echo.
echo   On this computer:    http://localhost:4180
echo   On other devices, use one of these with http:// in front and :4180 after:
ipconfig | findstr /c:"IPv4"
echo.
echo   Keep this window open. Close it to stop the preview.
echo.
node "preview\serve.js" "%~dp0site" 4180 0.0.0.0
echo.
echo   The preview stopped. If it says EADDRINUSE, it is already running somewhere else.
pause
