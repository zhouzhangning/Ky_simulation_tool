@echo off
set "PAGE=%~dp0ray-optics\dist\simulator\index.html"
if exist "%PAGE%" (
  start "" "%PAGE%"
  exit /b 0
)

echo Built simulator page was not found.
echo Building now...
cd /d "%~dp0ray-optics"
npm.cmd run build-simulator
if exist "%PAGE%" (
  start "" "%PAGE%"
) else (
  echo Build finished but simulator page is still missing.
  pause
)
