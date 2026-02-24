@echo off
setlocal EnableDelayedExpansion
color 0A

:: =========================
:: LANGUAGE SELECTION
:: =========================
cls
echo ==============================
echo   1 - Turkce
echo   2 - English
echo ==============================
set /p LANG=Select language / Dil secin (1/2): 

if "%LANG%"=="1" goto TR
if "%LANG%"=="2" goto EN

echo Invalid selection!
pause
exit

:: =========================
:: TURKCE METINLER
:: =========================
:TR
set TXT_TITLE=Flash Bellek Virus Temizleme
set TXT_ADMIN_REQ=Bu program yonetici yetkisi gerektirir.
set TXT_ADMIN_ASK=Yonetici olarak calistirilsin mi? (E/H):
set TXT_CANCEL=Islem iptal edildi.
set TXT_USB_ASK=Flash bellek harfini girin (Orn: E):
set TXT_USB_ERR=Surucu bulunamadi!
set TXT_C_ERR=C: surucusu kullanilamaz!
set TXT_DONE=Temizleme tamamlandi.
set TXT_INVALID=Gecersiz secim!
goto ADMIN_CHECK

:: =========================
:: ENGLISH TEXTS
:: =========================
:EN
set TXT_TITLE=Flash Drive Virus Cleaner
set TXT_ADMIN_REQ=This program requires administrator privileges.
set TXT_ADMIN_ASK=Do you want to run as administrator? (Y/N):
set TXT_CANCEL=Operation cancelled.
set TXT_USB_ASK=Enter flash drive letter (Ex: E):
set TXT_USB_ERR=Drive not found!
set TXT_C_ERR=C: drive is not allowed!
set TXT_DONE=Cleaning completed successfully.
set TXT_INVALID=Invalid selection!
goto ADMIN_CHECK

:: =========================
:: ADMIN CHECK
:: =========================
:ADMIN_CHECK
title %TXT_TITLE%

net session >nul 2>&1
if %errorlevel%==0 goto START

echo.
echo %TXT_ADMIN_REQ%
set /p ADMIN_CHOICE=%TXT_ADMIN_ASK%

if /I "%ADMIN_CHOICE%"=="E" goto RUN_AS_ADMIN
if /I "%ADMIN_CHOICE%"=="Y" goto RUN_AS_ADMIN

echo %TXT_CANCEL%
pause
exit

:RUN_AS_ADMIN
powershell -Command "Start-Process '%~f0' -Verb RunAs"
exit

:: =========================
:: MAIN PROGRAM
:: =========================
:START
cls
echo ==============================
echo   %TXT_TITLE%
echo ==============================
echo Powered By Ahmet Cinar ZEYBEK
echo.

set /p USB=%TXT_USB_ASK%
set USB=%USB:~0,1%

if /I "%USB%"=="C" (
    echo %TXT_C_ERR%
    pause
    exit
)

if not exist "%USB%:\" (
    echo %TXT_USB_ERR%
    pause
    exit
)

%USB%:
cd \

echo.
echo [1/4] Deleting shortcut (.LNK) viruses...
del /f /q *.lnk 2>nul

echo.
echo [2/4] Removing suspicious system folders...
for %%D in (sysvolume recycler resycled system~1) do (
    attrib -h -r -s %%D 2>nul
    rd /s /q %%D 2>nul
)

echo.
echo [3/4] Removing autorun.inf...
attrib -h -r -s autorun.inf 2>nul
del /f /q autorun.inf 2>nul

echo.
echo [4/4] Restoring hidden files and folders...
attrib -h -r -s /s /d *.*

echo.
echo ==============================
echo   %TXT_DONE%
echo ==============================
pause
endlocal
