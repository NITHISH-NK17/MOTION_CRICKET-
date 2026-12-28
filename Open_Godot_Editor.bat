@echo off
set "GODOT=%LOCALAPPDATA%\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.8-stable_win64.exe"
if not exist "%GODOT%" (
  echo Godot not found at: "%GODOT%"
  pause
  exit /b 1
)
start "" "%GODOT%" --editor --path "%~dp0."
