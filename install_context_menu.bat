@echo off
SETLOCAL EnableDelayedExpansion

:: Get the directory where this script is located
SET "SCRIPT_DIR=%~dp0"
:: Remove trailing backslash
SET "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"
SET "PS_SCRIPT=%SCRIPT_DIR%\structure_tool.ps1"

echo ---------------------------------------------------
echo      INSTALLING STRUCTURE TOOL (Context Menu + PATH)
echo ---------------------------------------------------
echo.

:: 1. Add to Context Menu (Right-Click)
echo [1/2] Adding Context Menu Items...
reg add "HKEY_CLASSES_ROOT\Directory\shell\CopyStructure" /ve /d "Copy Project Structure" /f >nul
reg add "HKEY_CLASSES_ROOT\Directory\shell\CopyStructure\command" /ve /d "powershell.exe -ExecutionPolicy Bypass -NoProfile -File \"%PS_SCRIPT%\" -TargetDir \"%%1\"" /f >nul

reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\CopyStructure" /ve /d "Copy Project Structure" /f >nul
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\CopyStructure\command" /ve /d "powershell.exe -ExecutionPolicy Bypass -NoProfile -File \"%PS_SCRIPT%\" -TargetDir \"%%V\"" /f >nul

:: Advanced Content Copy
reg add "HKEY_CLASSES_ROOT\Directory\shell\CopyStructureContent" /ve /d "Copy Structure + Content" /f >nul
reg add "HKEY_CLASSES_ROOT\Directory\shell\CopyStructureContent\command" /ve /d "powershell.exe -ExecutionPolicy Bypass -NoProfile -File \"%PS_SCRIPT%\" -TargetDir \"%%1\" -Content" /f >nul

reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\CopyStructureContent" /ve /d "Copy Structure + Content" /f >nul
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\CopyStructureContent\command" /ve /d "powershell.exe -ExecutionPolicy Bypass -NoProfile -File \"%PS_SCRIPT%\" -TargetDir \"%%V\" -Content" /f >nul
echo       - Context menu items installed.

:: 2. Add to PATH (Terminal Command)
echo.
echo [2/2] Adding '%SCRIPT_DIR%' to PATH...

:: Use PowerShell to safely add to User PATH without truncation
powershell -Command "$oldPath = [Environment]::GetEnvironmentVariable('Path', 'User'); if ($oldPath -notlike '*%SCRIPT_DIR%*') { [Environment]::SetEnvironmentVariable('Path', $oldPath + ';%SCRIPT_DIR%', 'User'); Write-Host '       - Added to PATH.' } else { Write-Host '       - Already in PATH.' }"

echo.
echo ---------------------------------------------------
echo    INSTALLATION COMPLETE!
echo ---------------------------------------------------
echo 1. Right-click any folder to see the options.
echo 2. RESTART your terminal/IDE to use the 'structure' command.
echo.
pause
