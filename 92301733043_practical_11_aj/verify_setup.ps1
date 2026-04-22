# ============================================================
# Login Session Demo - Quick Verification Script (PowerShell)
# This script helps verify your MySQL and Java setup
# ============================================================

Write-Host ""
Write-Host "============================================================"
Write-Host " Login Session Demo - Quick Verification (PowerShell)"
Write-Host "============================================================"
Write-Host ""

# Check Java
Write-Host "[CHECK 1] Checking Java Installation..."
try {
    $javaVersion = java -version 2>&1
    Write-Host "[OK] Java is installed"
    Write-Host $javaVersion
} catch {
    Write-Host "[ERROR] Java not found! Please install Java 8+"
    exit 1
}

Write-Host ""
Write-Host "[CHECK 2] Checking MySQL Connection..."
Write-Host ""
Write-Host "To test MySQL, manually run:"
Write-Host "  mysql -h localhost -u root -p"
Write-Host ""
Write-Host "(Verify MySQL is running and accessible)"
Write-Host ""

# Verify key files exist
Write-Host "[CHECK 3] Verifying Project Files..."

$requiredFiles = @(
    "pom.xml",
    "src\main\resources\db.properties",
    "src\main\java\org\example\auth\dao\UserDAO.java",
    "src\main\webapp\login.jsp",
    "src\main\webapp\UserAccount.jsp"
)

foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Host "[OK] $file found"
    } else {
        Write-Host "[ERROR] $file not found"
        exit 1
    }
}

Write-Host ""
Write-Host "[CHECK 4] Verifying MySQL Driver Dependency in pom.xml..."
$pomContent = Get-Content "pom.xml" -Raw
if ($pomContent -match "mysql-connector-java") {
    Write-Host "[OK] MySQL driver dependency found in pom.xml"
} else {
    Write-Host "[ERROR] MySQL driver not found in pom.xml"
    exit 1
}

Write-Host ""
Write-Host "[CHECK 5] Checking Documentation Files..."

$docFiles = @("README.md", "QUICK_START.md", "SETUP_GUIDE.md", "TROUBLESHOOTING.md", "SOLUTION_SUMMARY.md")

foreach ($file in $docFiles) {
    if (Test-Path $file) {
        Write-Host "[OK] $file found"
    } else {
        Write-Host "[WARNING] $file not found"
    }
}

Write-Host ""
Write-Host "============================================================"
Write-Host ""
Write-Host "[NEXT STEPS]:"
Write-Host ""
Write-Host "1. Verify MySQL is running:"
Write-Host "   - Open Command Prompt or PowerShell"
Write-Host "   - Type: mysql -h localhost -u root -p"
Write-Host "   - Enter your MySQL password"
Write-Host ""
Write-Host "2. Create database (in MySQL prompt):"
Write-Host "   - Type: CREATE DATABASE user_master;"
Write-Host "   - Type: USE user_master;"
Write-Host "   - Paste SQL from: db-init.sql"
Write-Host ""
Write-Host "3. Update db.properties with your MySQL password:"
Write-Host "   - Edit: src\main\resources\db.properties"
Write-Host "   - Set jdbc.password=YOUR_PASSWORD"
Write-Host ""
Write-Host "4. Build the project:"
Write-Host "   - In IntelliJ: Right-click pom.xml → Maven → Reload"
Write-Host "   - Maven panel → Lifecycle → clean (double-click)"
Write-Host "   - Maven panel → Lifecycle → package (double-click)"
Write-Host ""
Write-Host "5. Deploy to Tomcat:"
Write-Host "   - Copy target\92301733043_practical_11_aj.war to `$TOMCAT_HOME\webapps"
Write-Host "   - Start Tomcat"
Write-Host "   - Open: http://localhost:8080/92301733043_practical_11_aj/"
Write-Host ""
Write-Host "6. Login with:"
Write-Host "   - Username: alice"
Write-Host "   - Password: password123"
Write-Host ""
Write-Host "For detailed help, see:"
Write-Host "   - README.md - Overview"
Write-Host "   - QUICK_START.md - Quick reference"
Write-Host "   - SETUP_GUIDE.md - Detailed setup"
Write-Host "   - TROUBLESHOOTING.md - Error solutions"
Write-Host ""
Write-Host "============================================================"
Write-Host ""
