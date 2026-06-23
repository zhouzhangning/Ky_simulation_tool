@echo off
setlocal
set "LOCAL=%~dp0FreeCAD\bin\FreeCAD.exe"
set "PF=%ProgramFiles%\FreeCAD 1.1\bin\FreeCAD.exe"
set "PF2=%ProgramFiles%\FreeCAD 1.0\bin\FreeCAD.exe"
set "CHOCOLIB=%ChocolateyInstall%\lib\freecad\tools\FreeCAD\bin\FreeCAD.exe"

if exist "%LOCAL%" (
  start "" "%LOCAL%"
  exit /b 0
)
if exist "%PF%" (
  start "" "%PF%"
  exit /b 0
)
if exist "%PF2%" (
  start "" "%PF2%"
  exit /b 0
)
if exist "%CHOCOLIB%" (
  start "" "%CHOCOLIB%"
  exit /b 0
)

where FreeCAD.exe >nul 2>nul
if %errorlevel%==0 (
  start "" FreeCAD.exe
  exit /b 0
)

echo FreeCAD was not found.
echo.
echo Option 1: run install_freecad_choco.bat for quick Chocolatey install.
echo Option 2: run download_freecad_portable.ps1 to download official portable 7z.
pause
