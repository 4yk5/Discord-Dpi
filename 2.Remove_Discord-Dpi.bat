@echo off
setlocal
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"
set "LIB=%ROOT%\lib\common.bat"

call "%LIB%" init
call "%LIB%" elevate "%~f0"
if errorlevel 99 exit /b 0
call "%LIB%" banner "Remove Discord-Dpi Service"

call "%LIB%" progress 6 30 "Stopping Discord-Dpi service..."
sc stop "GoodbyeDPI" >nul 2>&1
call "%LIB%" progress 12 60 "Removing GoodbyeDPI & WinDivert services..."
call "%LIB%" cleanup_services
call "%LIB%" progress 20 100 "Cleanup complete!"
echo.
echo.
echo   %C_GREEN%[SUCCESS]%C_RESET% Discord-Dpi and WinDivert have been stopped and removed.
call "%LIB%" footer
pause
