Copy

@echo off
:: SETUP.bat
:: Run this ONCE (as Administrator) to install the audio switching module.
:: After this, TV_Mode.bat and PC_Mode.bat will handle audio automatically.

echo ============================================
echo  One-time setup: Installing AudioDeviceCmdlets
echo ============================================
echo.
echo This requires an internet connection.
echo If prompted about an untrusted repository, type Y and press Enter.
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Install-Module -Name AudioDeviceCmdlets -Force -Scope CurrentUser"

echo.
if %errorlevel% == 0 (
    echo SUCCESS! AudioDeviceCmdlets installed.
    echo You can now use TV_Mode.bat and PC_Mode.bat normally.
) else (
    echo Something went wrong. Try running this file as Administrator:
    echo Right-click SETUP.bat and select "Run as administrator"
)
echo.
pause
