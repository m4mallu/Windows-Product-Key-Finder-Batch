
@echo off
setlocal EnableExtensions

:: Set light green background
color 0B
mode con: cols=78 lines=32

:: Check for administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Registry location and value name
set "REGKEY=HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SoftwareProtectionPlatform"
set "VALUE=BackupProductKeyDefault"

:MENU
cls
echo ==============================================================
echo Windows Product Key Finder by Renjith Rajan (M4Mallu @ GitHub)
echo ==============================================================
echo.
echo.
echo.
echo.


:: Reset result variable
set "FOUND="

:: Retrieve registry value
for /f "tokens=2,*" %%A in ('reg query "%REGKEY%" /v "%VALUE%" 2^>nul ^| findstr /i /c:"%VALUE%"') do (
    set "FOUND=%%B"
)

:: Display result
if defined FOUND (
    echo|set /p="%FOUND%" | clip
    echo Product Key used in this PC: %FOUND%
    echo.
    echo Key successfully copied to clipboard!
) else (
    echo Product Key not found
)

echo.
echo.
echo.
echo =================================
echo.
echo Press any key to close...
pause >nul

endlocal
