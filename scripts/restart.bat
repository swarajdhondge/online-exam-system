@echo off
REM ============================================================
REM  restart.bat — Rebuild, redeploy, restart Tomcat
REM  Use this after making code changes.
REM ============================================================
call "%~dp0config.bat"

echo.
echo === Stopping Tomcat ===
call "%CATALINA_HOME%\bin\shutdown.bat" 2>nul
timeout /t 3 /nobreak >nul

echo.
echo === Building %WAR_NAME%.war ===
cd /d "%PROJECT_DIR%"
call mvn clean package -q
if %ERRORLEVEL% NEQ 0 (
    echo BUILD FAILED
    pause
    exit /b 1
)

echo === Deploying ===
copy /Y "%PROJECT_DIR%\target\%WAR_NAME%.war" "%CATALINA_HOME%\webapps\%WAR_NAME%.war"

REM Clean old exploded app so Tomcat unpacks fresh
if exist "%CATALINA_HOME%\webapps\%WAR_NAME%" (
    rmdir /S /Q "%CATALINA_HOME%\webapps\%WAR_NAME%"
)

echo === Starting Tomcat ===
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    for /f "tokens=1" %%b in ("%%a") do set "LOCAL_IP=%%b"
)
echo.
echo   Local:    http://localhost:8080/%WAR_NAME%/
echo   Network:  http://%LOCAL_IP%:8080/%WAR_NAME%/
echo.
call "%CATALINA_HOME%\bin\startup.bat"
