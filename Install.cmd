@echo off
rem Builds Blood FX if needed, installs it for this user and starts it.
setlocal
cd /d "%~dp0"
set "APP=%LOCALAPPDATA%\Programs\BloodFX"
set "OLD=%LOCALAPPDATA%\Programs\WobblyWindows"
if not exist "build" mkdir "build"
if not exist "build\BloodFX.exe" blood build wobbly.main -o build/BloodFX.exe || goto fail
taskkill /im BloodFX.exe >nul 2>&1 && ping -n 3 127.0.0.1 >nul
rem Versions before 0.5 had another name.
taskkill /im wobbly-windows.exe >nul 2>&1 && ping -n 3 127.0.0.1 >nul
if exist "%OLD%\wobbly-windows.exe" del "%OLD%\wobbly-windows.exe" & rmdir "%OLD%"
if not exist "%APP%" mkdir "%APP%" || goto fail
copy /y "build\BloodFX.exe" "%APP%\" >nul || goto fail
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Programs')+'\Blood FX.lnk'); $s.TargetPath=$env:APP+'\BloodFX.exe'; $s.Save()" || goto fail
start "" "%APP%\BloodFX.exe"
echo Installed and running. Open Blood FX from the Start menu to change it.
exit /b 0
:fail
echo Install failed.
pause
exit /b 1
