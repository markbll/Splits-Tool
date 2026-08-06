@echo off
:: ==========================================
:: PowerShell Execution Policy Fixer
:: ==========================================

:: Check for administrative permissions
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"

:: If error flag set, we do not have admin.
if '%errorlevel%' NEQ '0' (
    echo Requesting administrative privileges...
    goto UACPrompt
) else ( goto gotAdmin )

:UACPrompt
:: Create a temporary VBScript to trigger the UAC prompt and restart this batch file as Admin
echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
echo UAC.ShellExecute "%~s0", "", "", "runas", 1 >> "%temp%\getadmin.vbs"
"%temp%\getadmin.vbs"
exit /B

:gotAdmin
:: Clean up the temp VBScript and set the working directory
if exist "%temp%\getadmin.vbs" ( del "%temp%\getadmin.vbs" )
pushd "%CD%"
CD /D "%~dp0"

echo.
echo =========================================
echo  Setting PowerShell Execution Policy
echo =========================================
echo.

:: Set the execution policy for the Local Machine to RemoteSigned
echo Setting policy for Local Machine...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy RemoteSigned -Scope LocalMachine -Force"

:: Set the execution policy for the Current User to RemoteSigned (Fallback)
echo Setting policy for Current User...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"

echo.
echo =========================================
echo  SUCCESS!
echo =========================================
echo.
echo PowerShell Execution Policy is now set to 'RemoteSigned'.
echo You can now double-click and run your PowerShell scripts.
echo.
pause
