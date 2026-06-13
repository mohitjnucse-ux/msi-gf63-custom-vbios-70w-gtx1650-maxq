@echo off
setlocal EnableDelayedExpansion
chcp 437 >nul
 
:: ============================================================
::  AUTO-ELEVATE TO ADMINISTRATOR
:: ============================================================
net session >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)
 
title VBIOS Flash Utility - GTX 1650 Max-Q
mode con: cols=70 lines=35
color 0E
 
:: ============================================================
::  PATHS
:: ============================================================
pushd "%~dp0.."
set "NVFLASH=%CD%\scripts\nvflash64_patched_5.590.0.exe"
set "STOCK_ROM=%CD%\vbios\stock\Stock_40watt_vbios.rom"
set "CUSTOM_ROM=%CD%\vbios\custom\Custom_70watt_vbios.rom"
popd
 
:: ============================================================
::  DISCLAIMER
:: ============================================================
cls
echo.
echo  +==============================================================+
echo  ^|           ***  LEGAL DISCLAIMER / WARNING  ***              ^|
echo  +==============================================================+
echo  ^|                                                              ^|
echo  ^|  Flashing your GPU VBIOS carries serious risks including:   ^|
echo  ^|    - Permanent GPU damage / bricking                        ^|
echo  ^|    - Void of manufacturer warranty                          ^|
echo  ^|    - System instability or data loss                        ^|
echo  ^|    - Hardware damage from improper voltage / power limits   ^|
echo  ^|                                                              ^|
echo  ^|  The author of this script is NOT responsible for any       ^|
echo  ^|  damage, data loss, or consequences resulting from its use. ^|
echo  ^|                                                              ^|
echo  ^|          PROCEED ENTIRELY AT YOUR OWN RISK.                 ^|
echo  ^|                                                              ^|
echo  +==============================================================+
echo.
color 0C
set /p "ACCEPT=>  Do you understand and accept full responsibility? [Y/N]: "
if /I "!ACCEPT!" NEQ "Y" (
    echo.
    echo  [ABORTED] You must accept the disclaimer to continue.
    echo.
    timeout /t 3 >nul
    exit /b 0
)
 
:: ============================================================
::  CHECK FOR NVFLASH
:: ============================================================
color 0F
if not exist "!NVFLASH!" (
    color 0C
    echo.
    echo  [ERROR] NVFlash not found: !NVFLASH!
    echo          Place nvflash64.exe in the repo root folder.
    echo.
    pause
    exit /b 1
)
 
:: ============================================================
::  MAIN MENU
:: ============================================================
:MENU
cls
color 0F
echo.
echo  +==============================================================+
echo  ^|       VBIOS Flash Utility  ^|  GTX 1650 Max-Q               ^|
echo  +==============================================================+
echo  ^|                                                              ^|
echo  ^|   [1]  Flash STOCK VBIOS    (safe restore / recovery)       ^|
echo  ^|   [2]  Flash CUSTOM VBIOS   (70W unlocked)                  ^|
echo  ^|   [3]  Exit                                                  ^|
echo  ^|                                                              ^|
echo  +==============================================================+
echo.
set /p "CHOICE=>  Enter option (1-3): "
 
if "!CHOICE!"=="1" goto FLASH_STOCK
if "!CHOICE!"=="2" goto FLASH_CUSTOM
if "!CHOICE!"=="3" goto EXIT
 
color 0C
echo.
echo  [ERROR] Invalid option. Enter 1, 2, or 3.
echo.
timeout /t 2 >nul
goto MENU
 
:: ============================================================
::  OPTION 1 - FLASH STOCK
:: ============================================================
:FLASH_STOCK
cls
color 0E
echo.
echo  +==============================================================+
echo  ^|                    FLASH STOCK VBIOS                        ^|
echo  +==============================================================+
echo.
echo  ROM    : !STOCK_ROM!
echo  Action : Restore original manufacturer VBIOS
echo.
color 0C
echo  WARNING: Ensure system is on AC power.
echo           Do NOT interrupt the flash process.
echo.
color 0F
set /p "CONFIRM=>  Type YES to confirm: "
if /I "!CONFIRM!" NEQ "YES" (
    echo.
    echo  [CANCELLED] No changes were made.
    timeout /t 2 >nul
    goto MENU
)
if not exist "!STOCK_ROM!" (
    color 0C
    echo.
    echo  [ERROR] Stock ROM not found: !STOCK_ROM!
    echo.
    pause
    goto MENU
)
 
echo.
echo  [*] Disabling write protection...
"!NVFLASH!" --protectoff
echo.
echo  [*] Flashing stock VBIOS...
echo.
"!NVFLASH!" -6 "!STOCK_ROM!"
if !ERRORLEVEL! NEQ 0 (
    color 0C
    echo.
    echo  [FAILED] Flash did not complete. See output above.
    echo.
    echo  [*] Re-enabling write protection...
    "!NVFLASH!" --protecton
) else (
    color 0A
    echo.
    echo  [*] Re-enabling write protection...
    "!NVFLASH!" --protecton
    echo.
    echo  [SUCCESS] Stock VBIOS flashed. Reboot your system now.
)
echo.
color 0F
pause
goto MENU
 
:: ============================================================
::  OPTION 2 - FLASH CUSTOM
:: ============================================================
:FLASH_CUSTOM
cls
color 0C
echo.
echo  +==============================================================+
echo  ^|                FLASH CUSTOM VBIOS  (70W)                    ^|
echo  +==============================================================+
echo.
echo  ROM    : !CUSTOM_ROM!
echo  Action : Flash modified 70W unlocked VBIOS
echo.
echo  *** HIGH RISK OPERATION ***
echo      Verify Device ID and Subsystem ID match your GPU before
echo      proceeding. Wrong VBIOS = permanent brick.
echo      System must be on AC power.
echo.
color 0F
set /p "CONFIRM=>  Type YES to accept all risks: "
if /I "!CONFIRM!" NEQ "YES" (
    echo.
    echo  [CANCELLED] No changes were made.
    timeout /t 2 >nul
    goto MENU
)
if not exist "!CUSTOM_ROM!" (
    color 0C
    echo.
    echo  [ERROR] Custom ROM not found: !CUSTOM_ROM!
    echo.
    pause
    goto MENU
)
 
echo.
echo  [*] Disabling write protection...
"!NVFLASH!" --protectoff
echo.
echo  [*] Flashing custom 70W VBIOS...
echo.
"!NVFLASH!" -6 "!CUSTOM_ROM!"
if !ERRORLEVEL! NEQ 0 (
    color 0C
    echo.
    echo  [FAILED] Flash did not complete. See output above.
    echo.
    echo  [*] Re-enabling write protection...
    "!NVFLASH!" --protecton
) else (
    color 0A
    echo.
    echo  [*] Re-enabling write protection...
    "!NVFLASH!" --protecton
    echo.
    echo  [SUCCESS] Custom VBIOS flashed. Reboot your system now.
)
echo.
color 0F
pause
goto MENU
 
:: ============================================================
::  EXIT
:: ============================================================
:EXIT
cls
echo.
echo  Exiting VBIOS Flash Utility. Stay safe.
echo.
timeout /t 2 >nul
exit /b 0