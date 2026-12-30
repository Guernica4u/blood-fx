@echo off
rem Removes everything Install.cmd and Blood FX itself put on this PC.
setlocal
set "APP=%LOCALAPPDATA%\Programs\BloodFX"
taskkill /im BloodFX.exe >nul 2>&1 && ping -n 3 127.0.0.1 >nul
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v WobblyWindows /f >nul 2>&1
reg delete "HKCU\Software\WobblyWindows" /f >nul 2>&1
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Blood FX.lnk" 2>nul
del "%APP%\BloodFX.exe" 2>nul
rmdir "%APP%" 2>nul
echo Blood FX is gone.
pause
