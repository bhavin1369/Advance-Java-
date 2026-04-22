# User Registration Practical - Servlet Application

A practical web application that collects user information (UserName and Email-id) through an HTML form, stores the email-id in an XML file, and displays both values using a servlet.

## Project Structure

```
92301733043_practical_5_aj/
├── index.html              # HTML form to collect user data
├── UserServlet.java        # Servlet to process form data
├── web.xml                 # Web application deployment descriptor
├── emails.xml              # XML file to store email records
└── README.md               # This file
```

## Features

✓ **HTML Form**: User-friendly form to input UserName and Email-id
✓ **Servlet Processing**: Backend servlet processes form data
✓ **XML Storage**: Email IDs stored in XML file with timestamp
✓ **Display Results**: Shows username and email on response page
✓ **XSS Protection**: HTML escaping for security
✓ **Error Handling**: Proper error messages and validation

## Setup Instructions

### Prerequisites
- Java Development Kit (JDK) 8 or higher
- Apache Tomcat 9.x or higher
- IDE: Eclipse, IntelliJ IDEA, or NetBeans (optional)

### Step 1: Create Web Application Structure

Create the following folder structure in your Tomcat `webapps` directory:

```
tomcat/webapps/practical5/
├── index.html
├── WEB-INF/
│   ├── classes/
│   │   └── UserServlet.class (compiled)
│   └── web.xml
└── emails.xml
```

### Step 2: Compile the Servlet

```bash
# Navigate to project directory
cd C:\AJ\92301733043_practical_5_aj

# Compile UserServlet.java
# Make sure servlet-api.jar or jakarta.servlet-api.jar is in classpath
javac -cp "path/to/tomcat/lib/*" UserServlet.java
```

**For Tomcat 9:**
```bash
javac -cp "C:\path\to\apache-tomcat-9.x\lib\*" UserServlet.java
```

**For Tomcat 10+:**
```bash
javac -cp "C:\path\to\apache-tomcat-10.x\lib\*" UserServlet.java
```

### Step 3: Deploy the Application

Copy the following files to `tomcat/webapps/practical5/`:
- `index.html`
- `web.xml` → place in `WEB-INF/` folder
- `UserServlet.class` → place in `WEB-INF/classes/` folder
- `emails.xml` → place in root directory

### Step 4: Start Tomcat

```bash
# Windows
C:\path\to\apache-tomcat\bin\catalina.bat start

# Linux/Mac
/path/to/apache-tomcat/bin/catalina.sh start
```

### Step 5: Access the Application

Open your browser and navigate to:
```
http://localhost:8080/practical5/index.html
```

## How It Works

1. **Form Submission**: User enters UserName and Email-id in `index.html`
2. **Servlet Processing**: `UserServlet` receives POST request with form data
3. **XML Storage**: Email entry is added to `emails.xml` with timestamp
4. **Response Display**: Servlet generates HTML response showing both values
5. **Data Persistence**: Each submission adds a new entry to the XML file

## XML File Format

After submission, `emails.xml` will contain:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<users>
    <user>
        <username>John Doe</username>
        <email>john@example.com</email>
        <timestamp>2026-04-10 10:30:45</timestamp>
    </user>
    <user>
        <username>Jane Smith</username>
        <email>jane@example.com</email>
        <timestamp>2026-04-10 10:32:15</timestamp>
    </user>
</users>
```

## Key Code Highlights

### HTML Form (`index.html`)
- Username and Email input fields
- POST method to `/userservlet`
- Client-side validation (required fields)

### Servlet (`UserServlet.java`)
- Validates input parameters
- Creates/reads XML DOM document
- Adds user entry with timestamp
- Escapes HTML for security
- Generates styled HTML response

### XML Operations
- DOM API for XML parsing and creation
- Automatic file creation if not exists
- Pretty-print formatting with indentation
- Timestamp of each submission

## Error Handling

The application handles:
- Missing parameters (400 Bad Request)
- XML processing errors (500 Internal Server Error)
- File I/O errors with meaningful messages
- HTML escaping to prevent XSS attacks

## Testing Checklist

- [ ] HTML form displays correctly
- [ ] Form submission works
- [ ] Response page shows correct username and email
- [ ] `emails.xml` file contains new entries
- [ ] Multiple submissions create multiple XML entries
- [ ] HTML special characters are properly escaped
- [ ] Error messages display for missing fields

## Important Notes

- The `emails.xml` file should have read/write permissions for Tomcat
- Timestamp uses server time (LocalDateTime)
- Application uses UTF-8 encoding for proper character handling
- XSS protection through HTML entity escaping

## Modifications for Production

For production use, consider:
- Database instead of XML file
- Input validation and sanitization
- HTTPS for secure data transmission
- Session management
- User authentication
- Logging and monitoring

---
**Created for:** Practical 5 - Servlet Application
**Author:** Student ID: 92301733043
**Date:** 2026-04-10
