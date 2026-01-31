@echo off
REM ============================================================
REM  stop.bat — Stop Tomcat server
REM ============================================================
call "%~dp0config.bat"

echo.
echo === Stopping Tomcat ===
call "%CATALINA_HOME%\bin\shutdown.bat"
echo.
echo Tomcat stopped.
pause
