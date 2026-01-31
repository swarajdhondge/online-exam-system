@echo off
REM ============================================================
REM  deploy.bat — Build WAR and copy to Tomcat webapps
REM ============================================================
call "%~dp0config.bat"

echo.
echo === Building %WAR_NAME%.war ===
cd /d "%PROJECT_DIR%"
call mvn clean package -q
if %ERRORLEVEL% NEQ 0 (
    echo BUILD FAILED
    pause
    exit /b 1
)

echo === Deploying to Tomcat ===
copy /Y "%PROJECT_DIR%\target\%WAR_NAME%.war" "%CATALINA_HOME%\webapps\%WAR_NAME%.war"

REM Create exam_data directory for XML file storage (used by JNDI root_dir)
if not exist "%CATALINA_HOME%\bin\exam_data" mkdir "%CATALINA_HOME%\bin\exam_data"
if not exist "%CATALINA_HOME%\bin\exam_data\Connection.xml" (
    copy /Y "%PROJECT_DIR%\src\main\webapp\exam_data\Connection.xml" "%CATALINA_HOME%\bin\exam_data\"
)
if not exist "%CATALINA_HOME%\bin\exam_data\marks.xml" (
    copy /Y "%PROJECT_DIR%\src\main\webapp\exam_data\marks.xml" "%CATALINA_HOME%\bin\exam_data\"
)

echo.
echo Deployed: %CATALINA_HOME%\webapps\%WAR_NAME%.war
echo.
echo If Tomcat is running, it will auto-redeploy within a few seconds.
echo If not, run start.bat to start Tomcat.
pause
