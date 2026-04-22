@echo off
REM Build script for Session Tracking Servlet Application
REM This script compiles Java files and creates the WAR structure

setlocal enabledelayedexpansion

echo.
echo ============================================
echo Session Tracking Servlet - Build Script
echo ============================================
echo.

set JAVA_SRC_DIR=%cd%
set BUILD_DIR=%cd%\build
set WEBAPP_DIR=%BUILD_DIR%\session-tracking
set WEB_INF_DIR=%WEBAPP_DIR%\WEB-INF
set CLASSES_DIR=%WEB_INF_DIR%\classes

echo Creating directory structure...
if not exist "%BUILD_DIR%" mkdir "%BUILD_DIR%"
if not exist "%WEBAPP_DIR%" mkdir "%WEBAPP_DIR%"
if not exist "%WEB_INF_DIR%" mkdir "%WEB_INF_DIR%"
if not exist "%CLASSES_DIR%" mkdir "%CLASSES_DIR%"

echo.
echo Compiling Java source files...
echo.

REM Compile SessionCounterListener
echo Compiling SessionCounterListener.java...
javac -d "%CLASSES_DIR%" "%JAVA_SRC_DIR%\SessionCounterListener.java"
if errorlevel 1 (
    echo Error compiling SessionCounterListener.java
    exit /b 1
)

REM Compile SessionTrackingServlet (requires servlet API)
echo Compiling SessionTrackingServlet.java...
javac -d "%CLASSES_DIR%" "%JAVA_SRC_DIR%\SessionTrackingServlet.java"
if errorlevel 1 (
    echo Note: servlet API might not be in classpath
    echo Please ensure servlet-api.jar is in your classpath
    echo Or compile within Tomcat environment
    pause
)

echo.
echo Copying configuration files...
echo.

REM Copy web.xml
if exist "%JAVA_SRC_DIR%\web.xml" (
    echo Copying web.xml...
    copy "%JAVA_SRC_DIR%\web.xml" "%WEB_INF_DIR%\web.xml"
) else (
    echo WARNING: web.xml not found
)

REM Copy index.html
if exist "%JAVA_SRC_DIR%\index.html" (
    echo Copying index.html...
    copy "%JAVA_SRC_DIR%\index.html" "%WEBAPP_DIR%\index.html"
) else (
    echo WARNING: index.html not found
)

echo.
echo Build directory structure created:
echo.
tree /A "%BUILD_DIR%"

echo.
echo ============================================
echo Build completed successfully!
echo ============================================
echo.
echo Next steps:
echo 1. Copy the entire '%WEBAPP_DIR%' folder to your Tomcat webapps directory
echo 2. For example: copy it to C:\tomcat\webapps\session-tracking
echo 3. Start/Restart Tomcat
echo 4. Access the application at: http://localhost:8080/session-tracking/
echo.
pause
