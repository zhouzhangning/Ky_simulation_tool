@echo off
echo Project tool shortcuts
echo ======================
echo 1. Open Ray Optics
echo 2. Open SolveSpace
echo 3. Open FreeCAD
echo 4. Open this project folder
echo 0. Exit
echo.
set /p choice=Select:
if "%choice%"=="1" call "%~dp0..\..\03_Ray_Optics_Simulation\open_built_simulator.bat"
if "%choice%"=="2" call "%~dp0..\..\01_SolveSpace\open_solvespace.bat"
if "%choice%"=="3" call "%~dp0..\..\02_FreeCAD\open_freecad.bat"
if "%choice%"=="4" start "" "%~dp0"
if "%choice%"=="0" exit /b 0
pause
