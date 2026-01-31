@echo off
REM ============================================================
REM  firewall-allow-8080.bat — Allow port 8080 through Windows Firewall
REM  RIGHT-CLICK → Run as Administrator
REM ============================================================

echo.
echo Adding firewall rule for Tomcat (port 8080)...
netsh advfirewall firewall add rule name="Tomcat 8080" dir=in action=allow protocol=TCP localport=8080
echo.
if %ERRORLEVEL% EQU 0 (
    echo SUCCESS: Port 8080 is now open for incoming connections.
) else (
    echo FAILED: Run this script as Administrator.
)
echo.
pause
