@echo off
setlocal
echo ============================================
echo   Installing CampusPulse for Windows...
echo ============================================

set "SRC=%~dp0"
set "DEST=%LOCALAPPDATA%\CampusPulse"

if not exist "%DEST%" mkdir "%DEST%"
if not exist "%DEST%\js" mkdir "%DEST%\js"
if not exist "%DEST%\icons" mkdir "%DEST%\icons"
if not exist "%DEST%\Profile" mkdir "%DEST%\Profile"

copy /Y "%SRC%index.html" "%DEST%\" >nul
copy /Y "%SRC%styles.css" "%DEST%\" >nul
copy /Y "%SRC%manifest.webmanifest" "%DEST%\" >nul
copy /Y "%SRC%sw.js" "%DEST%\" >nul
xcopy /Y /Q "%SRC%js\*" "%DEST%\js\" >nul
xcopy /Y /Q "%SRC%icons\*" "%DEST%\icons\" >nul

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$dest = [Environment]::GetFolderPath('LocalApplicationData') + '\CampusPulse';" ^
  "$appUrl = 'file:///' + ($dest -replace '\\','/') + '/index.html';" ^
  "$edge = @((Join-Path ${env:ProgramFiles(x86)} 'Microsoft\Edge\Application\msedge.exe'), (Join-Path $env:ProgramFiles 'Microsoft\Edge\Application\msedge.exe')) | Where-Object { Test-Path $_ } | Select-Object -First 1;" ^
  "$chrome = @((Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe'), (Join-Path ${env:ProgramFiles(x86)} 'Google\Chrome\Application\chrome.exe')) | Where-Object { Test-Path $_ } | Select-Object -First 1;" ^
  "$browser = if ($edge) { $edge } elseif ($chrome) { $chrome } else { $null };" ^
  "$ws = New-Object -ComObject WScript.Shell;" ^
  "$targets = @(([Environment]::GetFolderPath('Desktop') + '\CampusPulse.lnk'), ([Environment]::GetFolderPath('Programs') + '\CampusPulse.lnk'));" ^
  "foreach ($lnkPath in $targets) {" ^
  "  $sc = $ws.CreateShortcut($lnkPath);" ^
  "  if ($browser) {" ^
  "    $sc.TargetPath = $browser;" ^
  "    $sc.Arguments = \"--app=$appUrl --user-data-dir=`\"$dest\Profile`\"\";" ^
  "    $sc.IconLocation = \"$browser,0\";" ^
  "  } else {" ^
  "    $sc.TargetPath = \"$dest\index.html\";" ^
  "  }" ^
  "  $sc.WorkingDirectory = $dest;" ^
  "  $sc.Description = 'CampusPulse Student Expense Tracker';" ^
  "  $sc.Save();" ^
  "}"

echo.
echo [OK] CampusPulse installed to %DEST%
echo [OK] Desktop and Start Menu shortcuts created.
echo.
pause
