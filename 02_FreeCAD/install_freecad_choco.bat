@echo off
echo Installing FreeCAD via Chocolatey.
echo Chocolatey package may lag behind the official GitHub release.
choco install freecad -y --params "/NoShortcut"
pause
