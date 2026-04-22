# Session Tracking and Session Counter using SessionListener

## Overview
This is a complete servlet application that demonstrates session tracking and maintains a real-time counter of active sessions using `HttpSessionListener`. The application tracks both individual session information and aggregated session statistics.

## Components

### 1. **SessionCounterListener.java**
A custom `HttpSessionListener` implementation that:
- Tracks the number of active sessions in real-time
- Maintains a total count of all sessions created
- Uses `AtomicInteger` for thread-safe operations
- Provides callback methods for session creation and destruction
- Logs session events to the console

#### Key Methods:
- `sessionCreated(HttpSessionEvent)`: Called when a new session is created
- `sessionDestroyed(HttpSessionEvent)`: Called when a session is invalidated/expires
- `getActiveSessionCount()`: Static method to get current active sessions
- `getTotalSessionCount()`: Static method to get total sessions ever created

### 2. **SessionTrackingServlet.java**
A servlet that displays session tracking information:
- Shows current session details (ID, creation time, last accessed time, etc.)
- Displays session counter statistics
- Allows users to set their name in the session
- Tracks page visits within a session
- Provides logout functionality
- Responsive HTML UI with styling

#### Features:
- **Session Information Display**: Shows session ID, creation time, last access time, max inactive interval
- **Session Counter Statistics**: Total sessions created and currently active sessions
- **User Personalization**: Save user name in session
- **Visit Counter**: Track how many times a user visits the page
- **Logout Functionality**: Manually invalidate session

### 3. **web.xml**
Deployment descriptor that:
- Registers the `SessionCounterListener`
- Configures servlet mappings
- Sets session timeout to 30 minutes
- Configures session tracking mode to COOKIE
- Sets welcome file to index.html

### 4. **index.html**
Welcome page that:
- Provides overview of the application
- Lists all features
- Contains link to access the session tracking servlet

## How It Works

### Session Creation Flow:
1. User accesses the application
2. If no session exists, a new session is created
3. `SessionCounterListener.sessionCreated()` is triggered
4. Active session count is incremented
5. Total session count is incremented
6. Session counters are stored in ServletContext for access by servlets

### Session Destruction Flow:
1. Session times out or user clicks logout
2. `SessionCounterListener.sessionDestroyed()` is triggered
3. Active session count is decremented
4. Total session count remains unchanged
5. Session information is logged

## Setup Instructions

### Prerequisites
- Java Development Kit (JDK) 8 or higher
- Apache Tomcat 8.5 or higher (or any Java Servlet container)
- Maven (optional, for building)

### Directory Structure
```
project-root/
├── SessionCounterListener.java     # Session Listener implementation
├── SessionTrackingServlet.java      # Session Tracking Servlet
├── web.xml                          # Deployment descriptor
├── index.html                       # Welcome page
└── README.md                        # This file
```

### Compilation

#### Option 1: Manual Compilation
```bash
# Compile the Java files
javac SessionCounterListener.java SessionTrackingServlet.java
```

#### Option 2: Using Tomcat
```bash
# Copy files to Tomcat's webapps/session-tracking/ directory
# Place compiled .class files in: WEB-INF/classes/
# Place web.xml in: WEB-INF/web.xml
```

### Deployment

1. Create a WAR file structure:
```
session-tracking/
├── WEB-INF/
│   ├── classes/
│   │   ├── SessionCounterListener.class
│   │   └── SessionTrackingServlet.class
│   └── web.xml
└── index.html
```

2. Place the `session-tracking` folder in Tomcat's `webapps` directory

3. Restart Tomcat

### Running the Application

1. Start Tomcat server
2. Open browser and navigate to: `http://localhost:8080/session-tracking/`
3. Click "Start Session Tracking" button
4. You'll see:
   - Your session ID
   - Current visitor count
   - Session creation and last accessed times
   - Visit count for your current session

### Testing Session Counters

1. **Single Browser Multiple Tabs:**
   - Open the application in multiple tabs of the same browser
   - All tabs share the same session (same Session ID)
   - Active sessions count remains 1

2. **Multiple Browsers:**
   - Open the application in different browsers (Firefox, Chrome, Edge)
   - Each browser gets a new session with different Session ID
   - You'll see the active sessions count increase

3. **Session Expiration:**
   - Leave a tab idle for 30 minutes (default timeout in web.xml)
   - Session expires and active sessions count decreases
   - Refresh the page to create a new session

4. **Manual Logout:**
   - Click the "Logout" button
   - Session is immediately invalidated
   - Active sessions count decreases

## Console Output Example

```
Session Created. SessionID: 7A7D2E9C1B6A5F8E9D4C3B2A1E0F
Active Sessions: 1
Total Sessions Created: 1

Session Created. SessionID: 9F4E7D6C5B9A4E3D2C1B0A9F8E7D6C
Active Sessions: 2
Total Sessions Created: 2

Session Destroyed. SessionID: 7A7D2E9C1B6A5F8E9D4C3B2A1E0F
Active Sessions: 1
Total Sessions Created: 2
```

## Key Features Explained

### 1. **Thread-Safe Counters**
Uses `AtomicInteger` for thread-safe increment/decrement operations without explicit synchronization.

### 2. **Session Listener Pattern**
Implements `HttpSessionListener` to hook into the servlet container's session lifecycle events.

### 3. **ServletContext Storage**
Counters are stored in `ServletContext` for easy access across different servlets and requests.

### 4. **Session Attributes**
- `visitCount`: Tracks how many times user visits the page
- `userName`: Stores user's name

### 5. **Session Configuration**
- Timeout: 30 minutes
- Tracking Mode: COOKIE
- HTTP Only: true (for security)

## Security Considerations

1. **HTTPOnly Cookie**: Session cookie is set as HTTPOnly to prevent XSS attacks
2. **Atomic Operations**: Thread-safe counters prevent race conditions
3. **Input Validation**: User input should be validated and sanitized
4. **HTTPS**: Use HTTPS in production environments (currently set to false in web.xml)

## Troubleshooting

### Sessions Not Being Tracked
- Ensure `SessionCounterListener` is registered in `web.xml`
- Check Tomcat logs for startup errors
- Verify the listener class is in the classpath

### Counter Not Updating
- Ensure cookies are enabled in your browser
- Check that session timeout is not 0
- Verify that the listener's callback methods are being called

### Multiple Sessions in One TabAll tabs of the same browser share one session by default. This is normal behavior.
- To test multiple sessions, use different browsers or private/incognito modes

## Enhancements You Can Make

1. **Database Integration**: Store session data in a database
2. **User Authentication**: Add login/logout functionality
3. **Session Data Persistence**: Use persistent session storage
4. **Session Analytics**: Track session duration, user paths, etc.
5. **Real-time Dashboard**: Use WebSocket to display real-time counter updates
6. **Session Clustering**: For load-balanced environments

## References

- [Java Servlet Specification](https://javaee.github.io/servlet-spec/)
- [HttpSessionListener Documentation](https://javaee.github.io/javaee-spec/javadocs/javax/servlet/http/HttpSessionListener.html)
- [Apache Tomcat Documentation](https://tomcat.apache.org/tomcat-9.0-doc/)

## License
This is a educational project for learning servlet session tracking.

## Author
Created for Practical 6 - Session Tracking with SessionListener
