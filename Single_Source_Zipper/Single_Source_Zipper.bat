@echo off
setlocal enabledelayedexpansion

:: ============================================================
:: bectura Software - Single_Source_Zipper
:: ============================================================
:: Description: Compresses a source directory into a ZIP file
:: Author: bectura Software
:: Version: 0.0.0
:: License: MIT
:: ============================================================

:: --- USER CONFIGURATION ---
set "SOURCE=E:\"
set "TARGET_FOLDER=C:\Backup"
set "FILENAME=Single_Source_Zipper_Backup"
:: ---------------------

:: STABLE ANSI COLOR DEFINITION
for /f %%e in ('echo prompt $E ^| cmd') do set "ESC=%%e"
set "B_CYAN=%ESC%[1;96m"
set "B_BLUE=%ESC%[1;94m"
set "B_WHITE=%ESC%[1;37m"
set "B_GREEN=%ESC%[1;92m"
set "B_RED=%ESC%[1;91m"
set "GRAY=%ESC%[90m"
set "RESET=%ESC%[0m"

:: ENABLE ANSI SUPPORT
reg add "HKCU\Console" /v VirtualTerminalLevel /t REG_DWORD /d 1 /f >nul 2>&1

:: ASCII HEADER
cls
echo %B_CYAN%      __               __                       %RESET%
echo %B_CYAN%     / /_  ___  _____ / /_ __  __  ___________  %RESET%
echo %B_CYAN%    / __ \/ _ \/ ___// __// / / / / ___/ __ `/  %RESET%
echo %B_CYAN%   / /_/ /  __/ /__ / /_ / /_/ / / /  / /_/ /   %RESET%
echo %B_CYAN%  /_.___/\___/\___/ \__/ \__,_/_/ /   \__,_/    %RESET%
echo %GRAY%  ------------------------------------------------%RESET%
echo %B_WHITE%   Single_Source_Zipper v0.0.0 ^| Open Source  %RESET%
echo %GRAY%      License: MIT %RESET%
echo.

:: DATE & TIME GENERATION
set "t=%time: =0%"
set "TIMESTAMP=%date:~-4%-%date:~3,2%-%date:~0,2%_%t:~0,2%-%t:~3,2%"
set "ZIEL_DATEI=%TARGET_DIR%\%FILENAME%_%TIMESTAMP%.zip"

:: VALIDATION
if not exist "%SOURCE%" (
    echo %B_RED%[!] ERROR: Source path "%SOURCE%" not found!%RESET%
    goto :END
)

if not exist "%TARGET_DIR%" (
    echo %B_BLUE%[+] Destination path not found. Creating directory...%RESET%
    mkdir "%TARGET_DIR%" >nul 2>&1
)

:: BACKUP PROCESS
echo %B_WHITE%[>] Starting compression...%RESET%
echo %GRAY%------------------------------------------------------------%RESET%

tar.exe -a -c -v -f "%ZIEL_DATEI%" -C "%SOURCE%" *

:: RESULT HANDLING
if exist "%ZIEL_DATEI%" (
    echo %GRAY%------------------------------------------------------------%RESET%
    echo %B_GREEN%[#] Single_Source_Zipper completed successfully!%RESET%
    echo.
    echo %B_BLUE%Saved to:%RESET% %GRAY%%ZIEL_DATEI%%RESET%
) else (
    echo.
    echo %B_RED%[!] ERROR: Backup failed. ZIP file was not created.%RESET%
)

:END
echo.
echo %B_CYAN%[bectura Software] Standby. Press any key to exit.%RESET%
pause >nul
