@echo off
set "APP=%~dp0solvespace_x64.exe"
if exist "%APP%" (
  start "" "%APP%"
) else (
  echo SolveSpace executable not found: %APP%
  pause
)
