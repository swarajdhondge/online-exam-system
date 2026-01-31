@echo off
REM ============================================================
REM  logs.bat — Open Tomcat log in real-time
REM  Press Ctrl+C to stop watching.
REM ============================================================
call "%~dp0config.bat"

echo.
echo === Tailing catalina.out (Ctrl+C to stop) ===
echo.

REM Find today's log file
set "LOG_FILE=%CATALINA_HOME%\logs\catalina.%date:~6,4%-%date:~3,2%-%date:~0,2%.log"

if exist "%LOG_FILE%" (
    type "%LOG_FILE%"
    echo.
    echo --- End of log. Run again to see new entries. ---
) else (
    echo No log file found for today.
    echo Check: %CATALINA_HOME%\logs\
    dir "%CATALINA_HOME%\logs\" /o-d /b 2>nul | findstr /i "catalina"
)
echo.
pause
