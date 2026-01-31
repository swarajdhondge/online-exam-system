@echo off
REM ============================================================
REM  start.bat — Start Tomcat server
REM ============================================================
call "%~dp0config.bat"

echo.
echo === Starting Tomcat ===
echo.

REM Get local IP for LAN access info
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    for /f "tokens=1" %%b in ("%%a") do set "LOCAL_IP=%%b"
)

echo After Tomcat starts, open in browser:
echo.
echo   Local:    http://localhost:8080/%WAR_NAME%/
echo   Network:  http://%LOCAL_IP%:8080/%WAR_NAME%/
echo.
echo Other PCs on the network use the Network URL above.
echo.

call "%CATALINA_HOME%\bin\startup.bat"
