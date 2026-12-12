@echo off
:: Discord-Dpi by 4yk5 - Shared UI, animation, elevation, and service helpers

if "%~1"=="init" goto :init
if "%~1"=="elevate" goto :elevate
if "%~1"=="banner" goto :banner
if "%~1"=="footer" goto :footer
if "%~1"=="progress" goto :progress
if "%~1"=="detect_arch" goto :detect_arch
if "%~1"=="cleanup_services" goto :cleanup_services
if "%~1"=="install_service" goto :install_service
goto :eof

:init
chcp 65001 >nul 2>&1
title Discord-Dpi  ^|  by 4yk5
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "C_RESET=%ESC%[0m"
set "C_CYAN=%ESC%[96m"
set "C_BLUE=%ESC%[94m"
set "C_MAGENTA=%ESC%[95m"
set "C_GREEN=%ESC%[92m"
set "C_YELLOW=%ESC%[93m"
set "C_RED=%ESC%[91m"
set "C_GRAY=%ESC%[90m"
set "C_WHITE=%ESC%[97m"
set "C_BOLD=%ESC%[1m"
goto :eof

:elevate
set "_CALLER=%~2"
net session >nul 2>&1
if %errorlevel% equ 0 goto :eof
cls
call "%~f0" banner "Administrator Elevation"
echo   %C_YELLOW%[!]%C_RESET% Administrator privileges are required to load the WinDivert driver.
echo   %C_GRAY%    Requesting UAC elevation...%C_RESET%
set "_ELEVATE_TARGET=%_CALLER%"
powershell -NoProfile -Command "Start-Sleep -Milliseconds 350; Start-Process -FilePath $env:_ELEVATE_TARGET -Verb RunAs" >nul 2>&1
exit /b 99

:banner
cls
setlocal enabledelayedexpansion
set "_SUB=%~2"
echo.
echo   %C_CYAN%╔════════════════════════════════════════════════════════════════╗%C_RESET%
echo   %C_CYAN%║%C_RESET%%C_BOLD%%C_WHITE%     ____  _                       _       ____  ____  ___      %C_RESET%%C_CYAN%║%C_RESET%
echo   %C_CYAN%║%C_RESET%%C_BOLD%%C_WHITE%    ^|  _ \(_)___  ___ ___  _ __ __^| ^|     ^|  _ \^|  _ \^|_ _^|     %C_RESET%%C_CYAN%║%C_RESET%
echo   %C_CYAN%║%C_RESET%%C_BOLD%%C_CYAN%    ^| ^| ^| ^| / __^|/ __/ _ \^| '__/ _` ^|_____^| ^| ^| ^| ^|_) ^|^| ^|      %C_RESET%%C_CYAN%║%C_RESET%
echo   %C_CYAN%║%C_RESET%%C_BOLD%%C_BLUE%    ^| ^|_^| ^| \__ \ (_^| (_) ^| ^| ^| (_^| ^|_____^| ^|_^| ^|  __/ ^| ^|      %C_RESET%%C_CYAN%║%C_RESET%
echo   %C_CYAN%║%C_RESET%%C_BOLD%%C_MAGENTA%    ^|____/^|_^|___/\___\___/^|_^|  \__,_^|     ^|____/^|_^|   ^|___^|     %C_RESET%%C_CYAN%║%C_RESET%
echo   %C_CYAN%║%C_RESET%                                                                %C_CYAN%║%C_RESET%
echo   %C_CYAN%║%C_RESET%         %C_GRAY%Discord-Only DPI Bypass%C_RESET%   ^|   %C_BOLD%%C_WHITE%Created by %C_CYAN%4yk5%C_RESET%          %C_CYAN%║%C_RESET%
echo   %C_CYAN%╚════════════════════════════════════════════════════════════════╝%C_RESET%
if defined _SUB echo   %C_GRAY%Mode:%C_RESET% %C_WHITE%!_SUB!%C_RESET%
endlocal
echo.
goto :eof

:footer
echo.
echo   %C_GRAY%────────────────────────────────────────────────────────────────%C_RESET%
echo   %C_GRAY%Discord-Dpi  ^|  Made by %C_CYAN%4yk5%C_RESET%  %C_GRAY%^|  github.com/4yk5/Discord-Dpi%C_RESET%
echo.
goto :eof

:progress
set "_FILL=%~2"
set "_PCT=%~3"
set "_MSG=%~4"
setlocal enabledelayedexpansion
set "_BAR="
for /L %%i in (1,1,20) do (
    if %%i leq %_FILL% (
        set "_BAR=!_BAR!█"
    ) else (
        set "_BAR=!_BAR!░"
    )
)
for /f "delims=" %%B in ("!_BAR!") do (
    endlocal
    set "_BAR=%%B"
)
<nul set /p "=%ESC%[2K%ESC%[1G  %C_CYAN%[%_BAR%]%C_RESET% %C_WHITE%%_PCT%%%%C_RESET%  %C_GRAY%%_MSG%%C_RESET%"
powershell -NoProfile -Command "Start-Sleep -Milliseconds 140" >nul 2>&1
goto :eof

:detect_arch
set "GDPI_ARCH=x86"
if /I "%PROCESSOR_ARCHITECTURE%"=="AMD64" set "GDPI_ARCH=x86_64"
if defined PROCESSOR_ARCHITEW6432 set "GDPI_ARCH=x86_64"
goto :eof

:cleanup_services
for %%S in (GoodbyeDPI WinDivert WinDivert14) do (
    sc stop "%%S" >nul 2>&1
    sc delete "%%S" >nul 2>&1
)
taskkill /F /IM goodbyedpi.exe >nul 2>&1
goto :eof

:install_service
set "_ROOT=%~2"
call "%~f0" detect_arch
set "_EXE=%_ROOT%\bin\%GDPI_ARCH%\goodbyedpi.exe"
set "_BL=%_ROOT%\config\discord_blacklist.txt"

if not exist "%_EXE%" (
    echo   %C_RED%[ERROR]%C_RESET% Missing binary: %_EXE%
    exit /b 1
)
if not exist "%_BL%" (
    echo   %C_RED%[ERROR]%C_RESET% Missing blacklist: %_BL%
    exit /b 1
)

call "%~f0" progress 4 20 "Stopping existing GoodbyeDPI / WinDivert services..."
call "%~f0" cleanup_services
call "%~f0" progress 10 50 "Registering Discord-Dpi Windows service (%GDPI_ARCH%)..."

sc create "GoodbyeDPI" binPath= "\"%_EXE%\" -5 --set-ttl 5 --blacklist \"%_BL%\"" start= "auto" >nul 2>&1
if errorlevel 1 (
    echo.
    echo.
    echo   %C_RED%[ERROR]%C_RESET% Failed to create the GoodbyeDPI service.
    exit /b 1
)
sc description "GoodbyeDPI" "Discord-Dpi by 4yk5 - Discord-only DPI bypass (no DNS hijack)." >nul 2>&1

call "%~f0" progress 16 80 "Starting Discord-Dpi service..."
sc start "GoodbyeDPI" >nul 2>&1
powershell -NoProfile -Command "Start-Sleep -Milliseconds 600" >nul 2>&1
call "%~f0" progress 20 100 "Verifying active service state..."
echo.
echo.
sc query "GoodbyeDPI" | findstr /I "RUNNING" >nul 2>&1
if %errorlevel% equ 0 goto :_verify_ok
echo   %C_YELLOW%[WARNING]%C_RESET% Service created, but did not report RUNNING immediately.
sc query "GoodbyeDPI"
goto :eof

:_verify_ok
echo   %C_GREEN%[SUCCESS]%C_RESET% Discord-Dpi is %C_GREEN%%C_BOLD%RUNNING%C_RESET% (auto-starts on Windows boot).
echo   %C_GRAY%Scope:%C_RESET%   %C_WHITE%Discord domains only (config\discord_blacklist.txt)%C_RESET%
echo   %C_GRAY%DNS:%C_RESET%     %C_WHITE%Unchanged (uses your system DNS)%C_RESET%
goto :eof
