@echo off
echo Sample Analysis Project
echo =======================
echo 1. Open input form
echo 2. Open FOV calculator
echo 3. Open Ray Optics
echo 4. Open SolveSpace
echo 5. Open FreeCAD
echo 6. Generate technical proposal
echo 7. Open project folder
echo 0. Exit
echo.
set /p choice=Select:
if "%choice%"=="1" start "" "%~dp0INPUT_FORM.html"
if "%choice%"=="2" call "%~dp0..\..\04_FOV_Lens_Calculator\open_fov_calculator.bat"
if "%choice%"=="3" call "%~dp0..\..\03_Ray_Optics_Simulation\open_built_simulator.bat"
if "%choice%"=="4" call "%~dp0..\..\01_SolveSpace\open_solvespace.bat"
if "%choice%"=="5" call "%~dp0..\..\02_FreeCAD\open_freecad.bat"
if "%choice%"=="6" call "%~dp0generate_proposal.bat"
if "%choice%"=="7" start "" "%~dp0"
if "%choice%"=="0" exit /b 0
pause
