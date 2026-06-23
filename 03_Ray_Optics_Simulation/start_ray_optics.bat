@echo off
cd /d "%~dp0ray-optics"
if not exist node_modules (
  npm install
)
npm start
