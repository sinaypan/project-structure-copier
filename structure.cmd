@echo off
:: Wrapper to run the PowerShell script from CMD/Terminal as 'structure'
:: Passes all arguments (%*) to the PS script

SET "SCRIPT_DIR=%~dp0"
:: Remove trailing slash if present (though %~dp0 usually has one)
IF "%SCRIPT_DIR:~-1%"=="\" SET "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

:: Execute PS script
powershell.exe -ExecutionPolicy Bypass -NoProfile -File "%SCRIPT_DIR%\structure_tool.ps1" %*
