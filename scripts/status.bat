@echo off
REM ============================================================
REM  status.bat — Check if Tomcat and the app are running
REM ============================================================
call "%~dp0config.bat"

echo.
echo === Checking Tomcat ===

REM Check for java process on port 8080
netstat -ano | findstr ":8080 " | findstr "LISTENING" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo Tomcat:  RUNNING on port 8080
) else (
    echo Tomcat:  NOT RUNNING
    pause
    exit /b 0
)

REM Show local IP
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    for /f "tokens=1" %%b in ("%%a") do set "LOCAL_IP=%%b"
)

echo.
echo === URLs ===
echo   Local:    http://localhost:8080/%WAR_NAME%/
echo   Network:  http://%LOCAL_IP%:8080/%WAR_NAME%/
echo.

REM Check if app is deployed
if exist "%CATALINA_HOME%\webapps\%WAR_NAME%.war" (
    echo App WAR:  Deployed
) else (
    echo App WAR:  NOT deployed — run deploy.bat first
)
if exist "%CATALINA_HOME%\webapps\%WAR_NAME%\AdminLogin.html" (
    echo App:      Unpacked and ready
) else (
    echo App:      Not unpacked yet (wait a few seconds or check logs)
)

echo.
pause
