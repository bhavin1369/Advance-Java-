# Quick Start Guide - Session Tracking Application

## 📋 Overview
This is a complete servlet application demonstrating session tracking and session counter using `HttpSessionListener`. The app tracks active sessions in real-time and displays session information.

## 📁 Project Files

| File | Purpose |
|------|---------|
| `SessionCounterListener.java` | HttpSessionListener implementation - tracks and counts sessions |
| `SessionTrackingServlet.java` | Main servlet - displays session info and counter statistics |
| `web.xml` | Deployment descriptor - registers listener and servlet |
| `index.html` | Welcome page |
| `build.bat` | Windows build script |
| `build.sh` | Linux/Mac build script |
| `README.md` | Detailed documentation |
| `COMPILATION_GUIDE.md` | Step-by-step compilation instructions |

## 🚀 Quick Start (5 minutes)

### 1. Prerequisites
- Java 8+ installed
- Tomcat 8.5+ installed
- Tomcat's servlet-api.jar available

### 2. Compile
**Windows:**
```batch
javac -cp "C:\tomcat\lib\servlet-api.jar" -d bin SessionCounterListener.java SessionTrackingServlet.java
```

**Linux/Mac:**
```bash
javac -cp "/tomcat/lib/servlet-api.jar" -d bin SessionCounterListener.java SessionTrackingServlet.java
```

### 3. Create WAR Structure
```
session-tracking/
├── WEB-INF/
│   ├── classes/
│   │   ├── SessionCounterListener.class
│   │   └── SessionTrackingServlet.class
│   └── web.xml
└── index.html
```

### 4. Deploy
Copy `session-tracking/` folder to `<TOMCAT_HOME>/webapps/`

### 5. Start Tomcat & Access
- Start Tomcat: `startup.bat` or `startup.sh`
- Open browser: `http://localhost:8080/session-tracking/`

## ✨ Key Features

| Feature | Description |
|---------|-------------|
| **Session Tracking** | Real-time tracking of individual user sessions |
| **Active Counter** | Displays currently active sessions |
| **Total Counter** | Total sessions created since startup |
| **Thread-Safe** | Uses AtomicInteger for concurrent access |
| **Session Info** | Shows session ID, creation time, last access |
| **User Name** | Personalize session with custom name |
| **Visit Counter** | Track page visits per session |
| **Responsive UI** | Modern, clean interface |
| **Session Listener** | Hooks into servlet container lifecycle |

## 📊 How to Test

### Test 1: Single Browser Tabs
1. Open app in multiple tabs
2. All tabs share same session
3. Active sessions = 1

### Test 2: Multiple Browsers
1. Open app in Chrome, Firefox, Safari
2. Each browser gets new session ID
3. See active sessions increase

### Test 3: Session Timeout
1. Leave page idle for 30 minutes
2. Session times out automatically
3. Counter decreases

### Test 4: Manual Logout
1. Click "Logout" button
2. Session destroyed immediately
3. Counter updates

## 🔧 Architecture

```
┌─────────────────────────────────────────┐
│         User Browser                    │
│    (Multiple Sessions/Tabs)             │
└────────────┬────────────────────────────┘
             │ HTTP Request
             ▼
┌─────────────────────────────────────────┐
│    SessionTrackingServlet               │
│  (Handles requests, displays info)      │
└────────────┬────────────────────────────┘
             │ Uses Session Data
             ▼
┌─────────────────────────────────────────┐
│    HttpSession (Container Managed)      │
│  (Stores user data, session ID)         │
└────────────┬────────────────────────────┘
             │ Lifecycle Events
             ▼
┌─────────────────────────────────────────┐
│    SessionCounterListener               │
│  (Tracks creation/destruction)          │
│  - Active Sessions Counter              │
│  - Total Sessions Counter               │
└─────────────────────────────────────────┘
```

## 📝 Session Lifecycle

```
1. User Accesses App
        ↓
2. Browser Sends Request
        ↓
3. SessionCounterListener.sessionCreated() Called
        ↓
4. Active Sessions Counter Incremented
        ↓
5. SessionTrackingServlet Displays Info
        ↓
6. User Interacts with App
        ↓
7. (Option A) Session Times Out
        OR
   (Option B) User Clicks Logout
        ↓
8. SessionCounterListener.sessionDestroyed() Called
        ↓
9. Active Sessions Counter Decremented
```

## 🎯 Code Highlights

### SessionCounterListener - Thread-Safe Counting
```java
private static AtomicInteger activeSessions = new AtomicInteger(0);

@Override
public void sessionCreated(HttpSessionEvent event) {
    activeSessions.incrementAndGet();  // Thread-safe
    totalSessions.incrementAndGet();
}

@Override
public void sessionDestroyed(HttpSessionEvent event) {
    activeSessions.decrementAndGet();  // Thread-safe
}
```

### SessionTrackingServlet - Session Display
```java
HttpSession session = request.getSession(true);
String sessionId = session.getId();
long creationTime = session.getCreationTime();
Integer visitCount = (Integer) session.getAttribute("visitCount");
```

### web.xml - Listener Registration
```xml
<listener>
    <listener-class>SessionCounterListener</listener-class>
</listener>
```

## 🐛 Troubleshooting

| Problem | Solution |
|---------|----------|
| Compilation error: "cannot find symbol" | Add servlet-api.jar to classpath |
| 404 error accessing app | Check WAR deployed to webapps/ |
| Sessions not tracked | Verify listener registered in web.xml |
| Counter not updating | Clear browser cache, enable cookies |
| Port 8080 already in use | Change port in Tomcat server.xml |

## 📚 What You Learn

- ✅ Servlet Listener Pattern
- ✅ Session Management in Java
- ✅ HttpSessionListener Interface
- ✅ Thread-Safe Counters with AtomicInteger
- ✅ Servlet Request/Response Handling
- ✅ Session Attributes and Lifecycle
- ✅ WAR File Structure
- ✅ Web Application Deployment

## 🔐 Security Features

- HTTPOnly Cookie Flag (prevents XSS)
- Thread-safe operations
- Input validation ready
- HTTPS support configured

## 📖 Next Steps

1. **Extend the Application:**
   - Add database persistence
   - Implement user authentication
   - Track session duration
   - Add per-user analytics

2. **Enhance UI:**
   - Add charts for session statistics
   - Real-time counter updates with WebSocket
   - Session history dashboard

3. **Scale:**
   - Session clustering for load balancing
   - Distributed session cache (Redis)
   - Event-driven architecture

## 💡 Tips

- **Debug Mode:** Check Tomcat logs for session events
- **Testing:** Use different browsers to simulate multiple users
- **Performance:** Monitor session count in production
- **Security:** Always use HTTPS in production
- **Monitoring:** Integrate with application monitoring tools

## 📞 Files Reference

**For Setup:** See `COMPILATION_GUIDE.md`
**For Details:** See `README.md`
**For Code:** See `SessionCounterListener.java` and `SessionTrackingServlet.java`

## ✅ Checklist

- [ ] JDK installed
- [ ] Tomcat installed
- [ ] Files compiled successfully
- [ ] WAR structure created
- [ ] Deployed to Tomcat webapps
- [ ] Tomcat started
- [ ] Application accessible at localhost:8080/session-tracking
- [ ] Session created successfully
- [ ] Counter increments/decrements correctly
- [ ] Multiple browsers create separate sessions

---

**Ready to get started?** → Run the build script and deploy! 🎉
