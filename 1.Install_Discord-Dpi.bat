@echo off
setlocal
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"
set "LIB=%ROOT%\lib\common.bat"

call "%LIB%" init
call "%LIB%" elevate "%~f0"
if errorlevel 99 exit /b 0
call "%LIB%" banner "Install Discord-Dpi Service"

echo   %C_GRAY%Installs an auto-start Windows service that ONLY targets%C_RESET%
echo   %C_GRAY%Discord domains without affecting your other apps or DNS.%C_RESET%
echo.

call "%LIB%" install_service "%ROOT%"
echo.
echo   %C_GRAY%Tip: Do not delete or move this folder while the service is installed.%C_RESET%
call "%LIB%" footer
pause
