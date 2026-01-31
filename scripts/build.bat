@echo off
REM ============================================================
REM  build.bat — Compile and package the WAR
REM ============================================================
call "%~dp0config.bat"

echo.
echo === Building %WAR_NAME%.war ===
echo.
cd /d "%PROJECT_DIR%"
call mvn clean package
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo BUILD FAILED
    pause
    exit /b 1
)
echo.
echo BUILD SUCCESS — target\%WAR_NAME%.war
pause
