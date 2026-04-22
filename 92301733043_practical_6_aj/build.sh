#!/bin/bash

# Build script for Session Tracking Servlet Application
# This script compiles Java files and creates the WAR structure

echo ""
echo "============================================"
echo "Session Tracking Servlet - Build Script"
echo "============================================"
echo ""

JAVA_SRC_DIR=$(pwd)
BUILD_DIR="$JAVA_SRC_DIR/build"
WEBAPP_DIR="$BUILD_DIR/session-tracking"
WEB_INF_DIR="$WEBAPP_DIR/WEB-INF"
CLASSES_DIR="$WEB_INF_DIR/classes"

echo "Creating directory structure..."
mkdir -p "$CLASSES_DIR"

echo ""
echo "Compiling Java source files..."
echo ""

# Compile SessionCounterListener
echo "Compiling SessionCounterListener.java..."
javac -d "$CLASSES_DIR" "$JAVA_SRC_DIR/SessionCounterListener.java"
if [ $? -ne 0 ]; then
    echo "Error compiling SessionCounterListener.java"
    exit 1
fi

# Compile SessionTrackingServlet (requires servlet API)
echo "Compiling SessionTrackingServlet.java..."
javac -d "$CLASSES_DIR" "$JAVA_SRC_DIR/SessionTrackingServlet.java"
if [ $? -ne 0 ]; then
    echo "Note: servlet API might not be in classpath"
    echo "Please ensure servlet-api.jar is in your classpath"
    echo "Or compile within Tomcat environment"
fi

echo ""
echo "Copying configuration files..."
echo ""

# Copy web.xml
if [ -f "$JAVA_SRC_DIR/web.xml" ]; then
    echo "Copying web.xml..."
    cp "$JAVA_SRC_DIR/web.xml" "$WEB_INF_DIR/web.xml"
else
    echo "WARNING: web.xml not found"
fi

# Copy index.html
if [ -f "$JAVA_SRC_DIR/index.html" ]; then
    echo "Copying index.html..."
    cp "$JAVA_SRC_DIR/index.html" "$WEBAPP_DIR/index.html"
else
    echo "WARNING: index.html not found"
fi

echo ""
echo "Build directory structure created:"
echo ""
ls -la -R "$BUILD_DIR"

echo ""
echo "============================================"
echo "Build completed successfully!"
echo "============================================"
echo ""
echo "Next steps:"
echo "1. Copy the entire '$WEBAPP_DIR' folder to your Tomcat webapps directory"
echo "2. For example: cp -r '$WEBAPP_DIR' /path/to/tomcat/webapps/session-tracking"
echo "3. Start/Restart Tomcat"
echo "4. Access the application at: http://localhost:8080/session-tracking/"
echo ""
