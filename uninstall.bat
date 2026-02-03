@echo off
SETLOCAL EnableDelayedExpansion

SET "SCRIPT_DIR=%~dp0"
IF "%SCRIPT_DIR:~-1%"=="\" SET "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

echo ---------------------------------------------------
echo      UNINSTALLING STRUCTURE TOOL
echo ---------------------------------------------------
echo.

:: 1. Remove Registry Keys
echo [1/2] Removing Context Menu Items...
reg delete "HKEY_CLASSES_ROOT\Directory\shell\CopyStructure" /f >nul 2>&1
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\CopyStructure" /f >nul 2>&1
reg delete "HKEY_CLASSES_ROOT\Directory\shell\CopyStructureContent" /f >nul 2>&1
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\CopyStructureContent" /f >nul 2>&1
echo       - Context menu items removed.

:: 2. Remove from PATH
echo.
echo [2/2] Removing from PATH...
powershell -Command "$target = '%SCRIPT_DIR%'; $oldPath = [Environment]::GetEnvironmentVariable('Path', 'User'); $newPath = ($oldPath -split ';' | Where-Object { $_ -ne $target }) -join ';'; [Environment]::SetEnvironmentVariable('Path', $newPath, 'User'); Write-Host '       - Removed from PATH.'"

echo.
echo ---------------------------------------------------
echo    UNINSTALLATION COMPLETE.
echo ---------------------------------------------------
pause
