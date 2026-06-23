@echo off
setlocal
:menu
cls
echo Optical Mechanical Learning Toolbox
echo ===================================
echo 1. Open launcher page
echo 2. Start SolveSpace
echo 3. Open FreeCAD / detect install
echo 4. Install FreeCAD via Chocolatey
echo 5. Download FreeCAD official portable archive
echo 6. Open Ray Optics built simulator
echo 7. Start Ray Optics dev server
echo 8. Open projects folder
echo 9. Create practice project
echo 10. Open workflow guide
echo 11. Open FOV lens calculator
echo 12. Create sample analysis project
echo 0. Exit
echo.
set /p choice=Select:

if "%choice%"=="1" start "" "%~dp000_index\optical_mechanical_toolbox_launcher.html"
if "%choice%"=="2" call "%~dp001_SolveSpace\open_solvespace.bat"
if "%choice%"=="3" call "%~dp002_FreeCAD\open_freecad.bat"
if "%choice%"=="4" call "%~dp002_FreeCAD\install_freecad_choco.bat"
if "%choice%"=="5" powershell -ExecutionPolicy Bypass -File "%~dp002_FreeCAD\download_freecad_portable.ps1"
if "%choice%"=="6" call "%~dp003_Ray_Optics_Simulation\open_built_simulator.bat"
if "%choice%"=="7" call "%~dp003_Ray_Optics_Simulation\start_ray_optics.bat"
if "%choice%"=="8" start "" "%~dp0projects"
if "%choice%"=="9" call "%~dp0create_practice_project.bat"
if "%choice%"=="10" start "" "%~dp000_index\workflow.md"
if "%choice%"=="11" call "%~dp004_FOV_Lens_Calculator\open_fov_calculator.bat"
if "%choice%"=="12" call "%~dp0create_sample_analysis_project.bat"
if "%choice%"=="0" exit /b 0

pause
goto menu
