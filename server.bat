:: server.bat
@echo off
setlocal EnableDelayedExpansion

:ask_ip
set /p "IP=Server IP (client bu adrese baglanacak): "
if "%IP%"=="" goto ask_ip

:ask_port
set /p "PORT=Port (orn 8000): "
if "%PORT%"=="" goto ask_port

set "DIR=%TEMP%\ash_chisel"
if not exist "%DIR%" mkdir "%DIR%"
cd /d "%DIR%"

if not exist chisel.exe (
    echo [*] chisel indiriliyor...
    curl -L -o chisel.zip "https://github.com/jpillora/chisel/releases/download/v1.13.1/chisel_1.13.1_windows_amd64.zip"
    tar -xf chisel.zip
    del chisel.zip
)

echo.
echo [*] Server: 0.0.0.0:%PORT%
echo [*] Client bu adrese baglanacak: %IP%:%PORT%
echo [*] RDP tuneli: client tarafi R:13389:127.0.0.1:3389
echo.
chisel.exe server -p %PORT% --reverse
