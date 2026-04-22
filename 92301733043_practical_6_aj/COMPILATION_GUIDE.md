# Compilation and Deployment Guide

## Prerequisites

1. **Java Development Kit (JDK)**
   - Version 8 or higher
   - Download from: https://www.oracle.com/java/technologies/downloads/

2. **Apache Tomcat**
   - Version 8.5 or higher
   - Download from: https://tomcat.apache.org/download-80.cgi

3. **Servlet API**
   - Included with Tomcat
   - Location: `<TOMCAT_HOME>/lib/servlet-api.jar`

## Step-by-Step Compilation

### Method 1: Manual Compilation (Windows)

```batch
# Navigate to project directory
cd C:\path\to\project

# Step 1: Create output directory
mkdir bin

# Step 2: Compile SessionCounterListener (no dependencies)
javac -d bin SessionCounterListener.java

# Step 3: Compile SessionTrackingServlet (requires servlet-api)
javac -cp "C:\tomcat\lib\servlet-api.jar" -d bin SessionTrackingServlet.java

# All files compiled - you should see .class files in bin\ directory
```

### Method 2: Manual Compilation (Linux/Mac)

```bash
# Navigate to project directory
cd /path/to/project

# Step 1: Create output directory
mkdir -p bin

# Step 2: Compile SessionCounterListener
javac -d bin SessionCounterListener.java

# Step 3: Compile SessionTrackingServlet
javac -cp "/tomcat/lib/servlet-api.jar" -d bin SessionTrackingServlet.java

# Verify compilation
ls -la bin/
```

### Method 3: Using Build Script (Automated)

**Windows:**
```batch
build.bat
```

**Linux/Mac:**
```bash
chmod +x build.sh
./build.sh
```

## Creating WAR Structure

Once compiled, create the following directory structure:

```
session-tracking/
├── WEB-INF/
│   ├── classes/
│   │   ├── SessionCounterListener.class
│   │   └── SessionTrackingServlet.class
│   └── web.xml
└── index.html
```

### Manual WAR Structure Creation

**Windows:**
```batch
mkdir session-tracking
mkdir session-tracking\WEB-INF
mkdir session-tracking\WEB-INF\classes

# Copy compiled classes
copy bin\*.class session-tracking\WEB-INF\classes\

# Copy configuration and web files
copy web.xml session-tracking\WEB-INF\
copy index.html session-tracking\
```

**Linux/Mac:**
```bash
mkdir -p session-tracking/WEB-INF/classes

# Copy compiled classes
cp bin/*.class session-tracking/WEB-INF/classes/

# Copy configuration and web files
cp web.xml session-tracking/WEB-INF/
cp index.html session-tracking/
```

## Deployment to Tomcat

### Method 1: Manual Deployment

1. **Stop Tomcat Server**
   ```bash
   # Windows
   %TOMCAT_HOME%\bin\shutdown.bat
   
   # Linux/Mac
   $TOMCAT_HOME/bin/shutdown.sh
   ```

2. **Copy Application**
   ```bash
   # Windows
   copy /r session-tracking\ "C:\tomcat\webapps\session-tracking\"
   
   # Linux/Mac
   cp -r session-tracking/ /tomcat/webapps/session-tracking/
   ```

3. **Start Tomcat Server**
   ```bash
   # Windows
   %TOMCAT_HOME%\bin\startup.bat
   
   # Linux/Mac
   $TOMCAT_HOME/bin/startup.sh
   ```

### Method 2: Hot Deployment (Tomcat Manager)

1. Access Tomcat Manager at: `http://localhost:8080/manager/html`
2. Username/Password: (default: admin/admin)
3. Click "Browse" and select the `session-tracking.war` file
4. Click "Deploy"

### Method 3: Using Tomcat Docker

```dockerfile
FROM tomcat:8.5
COPY session-tracking/ /usr/local/tomcat/webapps/session-tracking/
EXPOSE 8080
CMD ["catalina.sh", "run"]
```

## Troubleshooting Compilation Issues

### Issue: "javac: command not found"
**Solution:** 
- Add JDK bin directory to PATH
- Windows: Add `C:\Program Files\Java\jdk-<version>\bin` to PATH
- Linux/Mac: Add `$JAVA_HOME/bin` to PATH

### Issue: "package javax.servlet does not exist"
**Solution:**
- Add servlet-api.jar to classpath during compilation
- Example: `javac -cp "path/to/servlet-api.jar" -d bin SessionTrackingServlet.java`

### Issue: Class file too large or version mismatch
**Solution:**
- Ensure consistent JDK version
- Compile with: `javac -target 1.8 -source 1.8 ClassName.java`

## Verification After Deployment

1. **Check Tomcat Logs**
   ```bash
   # Windows
   type %TOMCAT_HOME%\logs\catalina.out
   
   # Linux/Mac
   tail -f $TOMCAT_HOME/logs/catalina.out
   ```

2. **Access the Application**
   - Open browser: `http://localhost:8080/session-tracking/`
   - Expected: Welcome page with "Start Session Tracking" button

3. **Check Application Logs**
   - Logs are written to Tomcat console
   - Check for session creation/destruction messages

4. **Test Functionality**
   - Create multiple browser sessions
   - Verify counter increments
   - Check session information display

## Quick Compilation Commands

### All-in-one Windows batch
```batch
@echo off
set TC=C:\tomcat
set CP=%TC%\lib\servlet-api.jar;%TC%\lib\servlet-api.jar;.

javac -cp "%CP%" -d bin SessionCounterListener.java SessionTrackingServlet.java

if errorlevel 1 (
    echo Compilation failed
    exit /b 1
) else (
    echo Compilation successful
)
```

### All-in-one Linux/Mac bash
```bash
#!/bin/bash
TC=/tomcat
CP="$TC/lib/servlet-api.jar:$TC/lib/servlet-api.jar:."

javac -cp "$CP" -d bin SessionCounterListener.java SessionTrackingServlet.java

if [ $? -eq 0 ]; then
    echo "Compilation successful"
else
    echo "Compilation failed"
    exit 1
fi
```

## IDE-based Compilation

### Using Eclipse
1. Create new Dynamic Web Project
2. Copy Java files to src/
3. Copy web.xml to WebContent/WEB-INF/
4. Copy index.html to WebContent/
5. Project → Build Automatically
6. Export as WAR file
7. Deploy to Tomcat

### Using IntelliJ IDEA
1. Create new Java Enterprise project
2. Add Tomcat Server configuration
3. Copy files to appropriate directories
4. Build → Build Artifacts
5. Run configuration to deploy

### Using NetBeans
1. Create new Web Application project
2. Copy Java files to Source Packages
3. Copy web.xml to WEB-INF folder
4. Copy index.html to web folder
5. Build project
6. Run on Tomcat Server

## Environment Variables Setup

### Windows
```batch
set JAVA_HOME=C:\Program Files\Java\jdk-<version>
set TOMCAT_HOME=C:\tomcat
set PATH=%JAVA_HOME%\bin;%PATH%
```

### Linux/Mac
```bash
export JAVA_HOME=/usr/lib/jvm/java-<version>
export TOMCAT_HOME=/opt/tomcat
export PATH=$JAVA_HOME/bin:$PATH
```

## Final Checklist

- [ ] JDK installed and PATH configured
- [ ] Tomcat installed and configured
- [ ] Source files present in project directory
- [ ] Compilation successful (no errors)
- [ ] WAR directory structure created correctly
- [ ] web.xml placed in WEB-INF/
- [ ] index.html placed in root
- [ ] Classes placed in WEB-INF/classes/
- [ ] Deployed to tomcat/webapps/
- [ ] Tomcat server started
- [ ] Application accessible at http://localhost:8080/session-tracking/

## Support

For issues or questions:
1. Check Tomcat logs for errors
2. Verify all files are in correct directories
3. Ensure JDK and Tomcat versions are compatible
4. Try rebuilding from scratch
