@echo off
setlocal
echo Uninstalling CampusPulse...

set "DEST=%LOCALAPPDATA%\CampusPulse"
set "DESKTOP_LNK=%USERPROFILE%\Desktop\CampusPulse.lnk"
set "START_LNK=%APPDATA%\Microsoft\Windows\Start Menu\Programs\CampusPulse.lnk"

if exist "%DESKTOP_LNK%" del /Q "%DESKTOP_LNK%"
if exist "%START_LNK%" del /Q "%START_LNK%"
if exist "%DEST%" rmdir /S /Q "%DEST%"

echo [OK] CampusPulse has been uninstalled.
pause
