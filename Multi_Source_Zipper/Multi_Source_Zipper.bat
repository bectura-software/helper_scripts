@echo off
setlocal enabledelayedexpansion

:: ============================================================
:: bectura Software - Multi_Source_Zipper
:: ============================================================
:: Description: Backup engine for multiple folders using Robocopy
:: Author: bectura Software
:: Version: 0.0.0
:: License: MIT
:: ============================================================

:: --- USER CONFIGURATION ---
:: Replace placeholders with your actual paths.
set "SOURCE={{SOURCE_PATH}}"
set "TARGET_FOLDER={{TARGET_FOLDER}}"

:: List of folders (shares) on the SOURCE to be backed up (separated by spaces)
:: NOTE: For folders with spaces, wrap them in quotes.
set "FOLDER_LIST=Folder1 Folder2 "Folder 3 with spaces""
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
echo %B_WHITE%   Multi_Source_Zipper v0.0.0 ^| Open Source   %RESET%
echo %GRAY%      License: MIT %RESET%
echo.

echo %B_BLUE%[i] System check in progress...%RESET%

:: VALIDATION: Check if paths are configured
if "%SOURCE%"=="{{SOURCE_PATH}}" (
    echo %B_RED%[!] ERROR: Please configure your source and destination paths in the script first!%RESET%
    goto :END
)

:: VALIDATION: Check if Source is reachable
if not exist "%SOURCE%" (
    echo %B_RED%[!] ERROR: Source "%SOURCE%" is unreachable!%RESET%
    echo %GRAY%Please check the USER CONFIGURATION in the script.%RESET%
    goto :END
)

:: DATE & TIME GENERATION
set "t=%time: =0%"
set "DATE=%date:~-4%-%date:~3,2%-%date:~0,2%_%t:~0,2%-%t:~3,2%"
set "FINAL_DEST=%TARGET_FOLDER%\Backup_%DATE%"

:: BACKUP PROCESS
echo %B_WHITE%[>] Starting multi-folder backup via Robocopy...%RESET%
echo %GRAY%------------------------------------------------------------%RESET%

:: PERFORMANCE ROBOCOPY FLAGS (Optimized for Samba/NAS shares)
set "OPTS=/E /COPY:DT /DCOPY:T /FFT /MT:16 /R:1 /W:2"

:: AUTOMATED LOOP THROUGH CONFIGURATION ARRAY
for %%F in (%FOLDER_LIST%) do (
    set "CURR_FOLDER=%%~F"
    
    :: Fix CMD issue with "&" character in console output
    set "DISPLAY_NAME=!CURR_FOLDER:&=^&!"
    
    echo %B_BLUE%[+] Backing up folder:%RESET% %B_WHITE%!DISPLAY_NAME!%RESET%
    
    if exist "%SOURCE%\!CURR_FOLDER!\" (
        robocopy "%SOURCE%\!CURR_FOLDER!" "%FINAL_DEST%\!CURR_FOLDER!" %OPTS%
    ) else (
        echo %B_RED%[!] WARNING: Folder "!DISPLAY_NAME!" does not exist on the source!%RESET%
    )
    echo %GRAY%............................................................%RESET%
)

:: RESULT HANDLING
if exist "%FINAL_DEST%" (
    echo %B_GREEN%[#] Multi_Source_Zipper completed successfully!%RESET%
    echo.
    echo %B_BLUE%Saved to:%RESET% 
    echo %GRAY%%FINAL_DEST%%RESET%
) else (
    echo.
    echo %B_RED%[!] ERROR: Backup failed. Destination directory was not created.%RESET%
)

:END
echo.
echo %B_CYAN%[bectura Software] Standby. Press any key to exit.%RESET%
pause >nul
