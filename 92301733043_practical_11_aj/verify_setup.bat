@echo off
REM ============================================================
REM Login Session Demo - Quick Verification Script
REM This script helps verify your MySQL and Java setup
REM ============================================================

setlocal enabledelayedexpansion

echo.
echo ============================================================
echo  Login Session Demo - Quick Verification
echo ============================================================
echo.

REM Check Java
echo [CHECK 1] Checking Java Installation...
java -version >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Java is installed
    java -version
) else (
    echo [ERROR] Java not found! Please install Java 8+
    exit /b 1
)

echo.
echo [CHECK 2] Checking MySQL Connection...
echo.
echo To test MySQL, you would normally run:
echo   mysql -h localhost -u root -p
echo.
echo (Manually verify MySQL is running and accessible)
echo.

REM Verify key files exist
echo [CHECK 3] Verifying Project Files...
if exist "pom.xml" (
    echo [OK] pom.xml found
) else (
    echo [ERROR] pom.xml not found in current directory
    exit /b 1
)

if exist "src\main\resources\db.properties" (
    echo [OK] db.properties found
) else (
    echo [ERROR] db.properties not found
    exit /b 1
)

if exist "src\main\java\org\example\auth\dao\UserDAO.java" (
    echo [OK] UserDAO.java found
) else (
    echo [ERROR] UserDAO.java not found
    exit /b 1
)

if exist "src\main\webapp\login.jsp" (
    echo [OK] login.jsp found
) else (
    echo [ERROR] login.jsp not found
    exit /b 1
)

if exist "src\main\webapp\UserAccount.jsp" (
    echo [OK] UserAccount.jsp found
) else (
    echo [ERROR] UserAccount.jsp not found
    exit /b 1
)

echo.
echo [CHECK 4] Verifying MySQL Driver Dependency in pom.xml...
findstr /i "mysql-connector-java" pom.xml >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] MySQL driver dependency found in pom.xml
) else (
    echo [ERROR] MySQL driver not found in pom.xml
    exit /b 1
)

echo.
echo [CHECK 5] Checking Documentation Files...
setlocal
set "missing=0"
for %%F in (README.md QUICK_START.md SETUP_GUIDE.md TROUBLESHOOTING.md SOLUTION_SUMMARY.md) do (
    if exist "%%F" (
        echo [OK] %%F found
    ) else (
        echo [WARNING] %%F not found
        set "missing=1"
    )
)

echo.
echo ============================================================
echo.
echo [NEXT STEPS]:
echo.
echo 1. Verify MySQL is running:
echo    - Open Command Prompt/PowerShell
echo    - Type: mysql -h localhost -u root -p
echo    - Enter your MySQL password
echo.
echo 2. Create database (in MySQL prompt):
echo    - Type: CREATE DATABASE user_master;
echo    - Type: USE user_master;
echo    - Paste SQL from: db-init.sql
echo.
echo 3. Update db.properties with your MySQL password:
echo    - Edit: src\main\resources\db.properties
echo    - Set jdbc.password=YOUR_PASSWORD
echo.
echo 4. Build the project:
echo    - In IntelliJ: Right-click pom.xml → Maven → Reload
echo    - Maven panel → Lifecycle → clean (double-click)
echo    - Maven panel → Lifecycle → package (double-click)
echo.
echo 5. Deploy to Tomcat:
echo    - Copy target\92301733043_practical_11_aj.war to %%TOMCAT_HOME%%\webapps
echo    - Start Tomcat
echo    - Open: http://localhost:8080/92301733043_practical_11_aj/
echo.
echo 6. Login with:
echo    - Username: alice
echo    - Password: password123
echo.
echo For detailed help, see:
echo    - README.md - Overview
echo    - QUICK_START.md - Quick reference
echo    - SETUP_GUIDE.md - Detailed setup
echo    - TROUBLESHOOTING.md - Error solutions
echo.
echo ============================================================
echo.
pause
