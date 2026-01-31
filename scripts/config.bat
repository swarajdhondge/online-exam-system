@echo off
REM ============================================================
REM  config.bat — Central configuration for all scripts
REM  Edit the paths below to match your machine.
REM ============================================================

REM --- Java ---
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-21.0.9.10-hotspot"

REM --- Maven ---
set "MAVEN_HOME=C:\Users\Kaaate\tools\apache-maven-3.9.12"

REM --- Tomcat ---
set "CATALINA_HOME=C:\Users\Kaaate\tools\apache-tomcat-9.0.115"

REM --- Project ---
set "PROJECT_DIR=d:\Projects\Online_Exam"
set "WAR_NAME=sample_exam"

REM --- Derived (don't edit) ---
set "PATH=%JAVA_HOME%\bin;%MAVEN_HOME%\bin;%CATALINA_HOME%\bin;%PATH%"
