@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
color 09
title Pulto's Hub - CPU Name Utility

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo This tool must be run as Administrator.
    echo Right-click and choose "Run as administrator".
    pause
    exit /b
)

set REG_PATH=HKLM\HARDWARE\DESCRIPTION\System\CentralProcessor\0
set REG_VALUE=ProcessorNameString
set BACKUP_DIR=%LOCALAPPDATA%\PultoCPU
set BACKUP_FILE=%BACKUP_DIR%\original_cpu.txt
set DISCORD_URL=https://guns.lol/23pulto

if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"


if not exist "%BACKUP_FILE%" (
    for /f "tokens=2,*" %%A in ('reg query "%REG_PATH%" /v %REG_VALUE% ^| find "%REG_VALUE%"') do (
        echo %%B>"%BACKUP_FILE%"
    )
)

cls
echo.  ██▓███   █    ██  ██▓  ▄▄▄█████▓ ▒█████    ██████     ██░ ██  █    ██  ▄▄▄▄   
echo. ▓██░  ██▒ ██  ▓██▒▓██▒  ▓  ██▒ ▓▒▒██▒  ██▒▒██    ▒    ▓██░ ██▒ ██  ▓██▒▓█████▄ 
echo. ▓██░ ██▓▒▓██  ▒██░▒██░  ▒ ▓██░ ▒░▒██░  ██▒░ ▓██▄      ▒██▀▀██░▓██  ▒██░▒██▒ ▄██
echo. ▒██▄█▓▒ ▒▓▓█  ░██░▒██░  ░ ▓██▓ ░ ▒██   ██░  ▒   ██▒   ░▓█ ░██ ▓▓█  ░██░▒██░█▀  
echo. ▒██▒ ░  ░▒▒█████▓ ░██████▒▒██▒ ░ ░ ████▓▒░▒██████▒▒   ░▓█▒░██▓▒▒█████▓ ░▓█  ▀█▓
echo. ▒▓▒░ ░  ░░▒▓▒ ▒ ▒ ░ ▒░▓  ░▒ ░░   ░ ▒░▒░▒░ ▒ ▒▓▒ ▒ ░    ▒ ░░▒░▒░▒▓▒ ▒ ▒ ░▒▓███▀▒
echo. ░▒ ░     ░░▒░ ░ ░ ░ ░ ▒  ░  ░      ░ ▒ ▒░ ░ ░▒  ░ ░    ▒ ░▒░ ░░░▒░ ░ ░ ▒░▒   ░ 
echo. ░░        ░░░ ░ ░   ░ ░   ░      ░ ░ ░ ▒  ░  ░  ░      ░  ░░ ░ ░░░ ░ ░  ░    ░ 
echo.            ░         ░  ░           ░ ░        ░      ░  ░  ░   ░      ░      
echo.                                                                            ░ 
echo.
echo  [1] Change CPU Name
echo  [2] Restore CPU Name (From Backup)
echo  [3] Create Restore Point
echo  [4] Use Restore Point
echo  [5] Guns.lol page
echo  [6] Exit
echo.
set /p choice=Select an option (1-6): 

if "%choice%"=="1" goto CHANGE
if "%choice%"=="2" goto RESTORE
if "%choice%"=="3" goto RESTOREPOINT
if "%choice%"=="4" goto SYSTEMRESTORE
if "%choice%"=="6" exit
if "%choice%"=="5" goto Gunslol

goto MENU

:CHANGE
cls
echo ------------------------------------------
echo Enter the CPU you want to change too
echo             Made By Pulto
echo ------------------------------------------
echo.

set "NEWCPU="
set /p NEWCPU=New CPU Name: 

if not defined NEWCPU (
    echo.
    echo No input detected. Nothing was changed.
    pause
    goto MENU
)

reg add "%REG_PATH%" /v %REG_VALUE% /t REG_SZ /d "!NEWCPU!" /f >nul

if %errorlevel% neq 0 (
    echo Failed to update CPU name.
) else (
    echo CPU name updated successfully.
)

pause
goto MENU

:RESTORE
cls
if not exist "%BACKUP_FILE%" (
    echo No backup file found.
    pause
    goto MENU
)

set /p ORIGINALCPU=<"%BACKUP_FILE%"

reg add "%REG_PATH%" /v %REG_VALUE% /t REG_SZ /d "%ORIGINALCPU%" /f >nul

echo.
echo Original CPU name restored.
pause
goto MENU

:RESTOREPOINT
cls
echo Creating system restore point...
powershell -command "Checkpoint-Computer -Description 'Pulto Backup restore' -RestorePointType 'MODIFY_SETTINGS'" >nul 2>&1

echo.
echo Restore point created (if enabled).
pause
goto MENU

:SYSTEMRESTORE
cls
echo Opening System Restore...
rstrui.exe
goto MENU

:Gunslol
cls
echo Opening Guns.lol Page...
start "" "%DISCORD_URL%"
timeout /t 2 >nul
goto MENU
