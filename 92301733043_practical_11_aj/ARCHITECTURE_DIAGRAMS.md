# Architecture & Flow Diagrams

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         CLIENT (Browser)                        │
│                                                                 │
│  http://localhost:8080/92301733043_practical_11_aj/           │
└─────────────────┬───────────────────────────────────────────────┘
                  │ HTTP Request/Response
                  ▼
┌─────────────────────────────────────────────────────────────────┐
│                   TOMCAT WEB SERVER (Port 8080)                │
│                                                                 │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │            92301733043_practical_11_aj                   │  │
│  │                  (WAR Application)                       │  │
│  │                                                          │  │
│  │  ┌──────────────────────────────────────────────────┐   │  │
│  │  │  JSP Pages                                       │   │  │
│  │  │  - index.jsp ─────────┐                         │   │  │
│  │  │  - login.jsp          │                         │   │  │
│  │  │  - UserAccount.jsp ◄──┼─────────────────┐       │   │  │
│  │  └──────────────────────────────────────────┼───────┘   │  │
│  │                                             │            │  │
│  │  ┌──────────────────────────────────────────┼────────┐   │  │
│  │  │  Servlets (Java Classes)                 │        │   │  │
│  │  │  - LoginServlet ◄──────────────┼─────────┘        │   │  │
│  │  │    POST /login                 │                  │   │  │
│  │  │  - LogoutServlet ◄─────────────┼─────────────┐    │   │  │
│  │  │    GET /logout                 │             │    │   │  │
│  │  └──────────────────────────────────────────────┼────┘   │  │
│  │                                                 │         │  │
│  │  ┌──────────────────────────────────────────────┼──────┐  │  │
│  │  │  Business Logic (DAO Pattern)                │      │  │  │
│  │  │  - UserDAO.java                             │      │  │  │
│  │  │    └─ authenticate(user, pass)              │      │  │  │
│  │  │  - User.java (Data Model)                   │      │  │  │
│  │  └──────────┬───────────────────────────────────┘      │  │  │
│  │             │                                           │  │  │
│  │  WEB-INF/lib/                                          │  │  │
│  │  - mysql-connector-java-8.0.33.jar                    │  │  │
│  │    (JDBC Driver)                                      │  │  │
│  └──────────────┼───────────────────────────────────────┘  │
│                 │ JDBC Connection
│                 │ (java.sql.Connection)
│                 ▼
├─────────────────────────────────────────────────────────────────┤
│           MySQL Database (localhost:3306)                       │
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │ Database: user_master                                  │   │
│  │                                                         │   │
│  │ Table: users                                            │   │
│  │ ┌─────────────────────────────────────────────────┐   │   │
│  │ │ id | username | password    | first_name | last │   │   │
│  │ ├─────────────────────────────────────────────────┤   │   │
│  │ │ 1  | alice   | password123 | Alice      | ...  │   │   │
│  │ │ 2  | bob     | secret456   | Bob        | ...  │   │   │
│  │ │... | ...     | ...         | ...        | ...  │   │   │
│  │ └─────────────────────────────────────────────────┘   │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Request/Response Flow Diagram

```
START
  │
  ▼
┌────────────────────────────┐
│ Client Opens Application   │
│ GET /92301733043...       │
└────────────────────────────┘
  │
  ▼
┌────────────────────────────┐
│ index.jsp                  │
│ (Redirect to login)        │
└────────────────────────────┘
  │
  ▼
┌────────────────────────────────────┐
│ Browser Request login.jsp          │
│ GET /92301733043.../login.jsp     │
└────────────────────────────────────┘
  │
  ▼
┌────────────────────────────────────┐
│ LoginServlet.doGet()               │
│ (Forward to login.jsp)             │
└────────────────────────────────────┘
  │
  ▼
┌────────────────────────────────────┐
│ Display Login Form                 │
│ - Username input field             │
│ - Password input field             │
│ - Submit button                    │
└────────────────────────────────────┘
  │
  ▼
┌────────────────────────────────────────────┐
│ User Enters Credentials                    │
│ Username: alice                            │
│ Password: password123                      │
│ Clicks: Login Button                       │
└────────────────────────────────────────────┘
  │
  ▼
┌────────────────────────────────────────────┐
│ Form Submits to LoginServlet               │
│ POST /92301733043.../login                │
│ Parameters:                                │
│ - username=alice                           │
│ - password=password123                     │
└────────────────────────────────────────────┘
  │
  ▼
┌────────────────────────────────────────────┐
│ LoginServlet.doPost()                      │
│ - Get username & password from request     │
└────────────────────────────────────────────┘
  │
  ▼
┌────────────────────────────────────────────┐
│ UserDAO.authenticate(username, password)   │
│ - Create database connection               │
│ - Execute SQL query                        │
│ - Check credentials                        │
└────────────────────────────────────────────┘
  │
  ▼
  ├─────────────────────────────────────────────────────────┐
  │ Credentials Found?                                      │
  └─────────────┬──────────────────────────────┬───────────┘
                │ YES                           │ NO
                ▼                               ▼
      ┌──────────────────────┐      ┌────────────────────────┐
      │ Credentials Valid    │      │ Credentials Invalid    │
      │ - Create session     │      │ - Set error attribute  │
      │ - Store User object  │      │ - Forward to login.jsp │
      │ - Redirect to Account│      │ - Show error message   │
      └──────────────────────┘      └────────────────────────┘
                │                               │
                ▼                               ▼
      ┌──────────────────────┐      ┌────────────────────────┐
      │ UserAccount.jsp      │      │ Display Login Form     │
      │ - Check session OK   │      │ - With error message   │
      │ - Display user info  │      │ - User can retry       │
      │ - Show logout link   │      └────────────────────────┘
      │                      │                   │
      │ Display:             │                   ▼
      │ Welcome, Alice!      │            User Retry Login
      │ Username: alice      │                   │
      │ Full name: Alice ... │                   └──► (Back to form)
      │ [Logout link]        │
      │                      │
      └──────────────────────┘
                │
                ▼
      ┌──────────────────────────────────┐
      │ User Clicks Logout Link          │
      │ GET /92301733043.../logout       │
      └──────────────────────────────────┘
                │
                ▼
      ┌──────────────────────────────────┐
      │ LogoutServlet.doGet()            │
      │ - Invalidate session             │
      │ - Redirect to login.jsp          │
      └──────────────────────────────────┘
                │
                ▼
      ┌──────────────────────────────────┐
      │ Session Cleared                  │
      │ Redirected to Login              │
      └──────────────────────────────────┘
                │
                ▼
              END
```

---

## Session Management Flow

```
┌─────────────────────────────────────────────────────────────┐
│  Session Lifecycle                                          │
└─────────────────────────────────────────────────────────────┘

LOGIN
  │
  ├─ LoginServlet receives POST request
  │
  ├─ Validates credentials with database
  │
  ├─ SUCCESS: HttpSession session = request.getSession(true)
  │    └─ Creates new session with JSESSIONID
  │    └─ session.setAttribute("user", userObject)
  │
  └─ Redirect to UserAccount.jsp
     │
     ├─ Browser receives redirect with Set-Cookie header
     │  JSESSIONID=abc123def456...
     │
     └─ Browser stores cookie and sends with next request


BROWSING (with session)
  │
  ├─ User accesses UserAccount.jsp
  │  Browser sends request with: Cookie: JSESSIONID=abc123def456...
  │
  ├─ Tomcat recognizes session ID
  │
  ├─ Servlet retrieves session object
  │  User user = (User) session.getAttribute("user")
  │
  └─ Display user information
     Session data persists across requests


LOGOUT
  │
  ├─ LogoutServlet receives GET request with JSESSIONID cookie
  │
  ├─ Retrieves session object
  │  HttpSession session = request.getSession(false)
  │
  ├─ Invalidates session
  │  session.invalidate()
  │  └─ Removes all session data
  │  └─ Tomcat deletes session object
  │
  ├─ Browser may still have old cookie, but Tomcat ignores it
  │
  └─ Redirect to login.jsp
     └─ Next request: session = null


SESSION SECURITY
  │
  ├─ JSESSIONID cookie contains random token
  │  └─ Cannot guess valid session ID
  │
  ├─ Session stored on server only
  │  └─ User data never leaves server
  │
  ├─ Session timeout (default 30 minutes)
  │  └─ Automatically invalidated if inactive
  │
  └─ HTTPS recommended for production
     └─ Prevents cookie interception
```

---

## Database Query Sequence

```
User Login Request
    │
    ├─ UserDAO receives authenticate(username, password)
    │
    ├─ Get connection:
    │  └─ DriverManager.getConnection(url, user, password)
    │
    ├─ Prepare SQL statement:
    │  └─ "SELECT id, username, first_name, last_name 
    │      FROM users WHERE username=? AND password=?"
    │
    ├─ Set parameters (prevents SQL injection):
    │  ├─ ps.setString(1, username)  // alice
    │  └─ ps.setString(2, password)  // password123
    │
    ├─ Execute query:
    │  └─ rs = ps.executeQuery()
    │
    └─ Process result:
        │
        ├─ IF rs.next() (row found):
        │  ├─ Create User object
        │  ├─ Set user properties from ResultSet:
        │  │  ├─ id = 1
        │  │  ├─ username = "alice"
        │  │  ├─ firstName = "Alice"
        │  │  └─ lastName = "Anderson"
        │  └─ Return Optional.of(user)
        │
        └─ ELSE (no matching row):
           └─ Return Optional.empty()

Database Query Detail:
┌────────────────────────────────────────────────┐
│ SELECT id, username, first_name, last_name     │
│ FROM users                                      │
│ WHERE username = ? AND password = ?             │
│                                                │
│ Parameters:                                    │
│ [1] = "alice"                                  │
│ [2] = "password123"                            │
│                                                │
│ MySQL executes:                                │
│ SELECT id, username, first_name, last_name    │
│ FROM users                                      │
│ WHERE username='alice' AND password='pass...' │
│                                                │
│ Result Set:                                    │
│ ┌──────┬──────────┬────────────┬────────────┐ │
│ │ id   │ username │ first_name │ last_name  │ │
│ ├──────┼──────────┼────────────┼────────────┤ │
│ │ 1    │ alice    │ Alice      │ Anderson   │ │
│ └──────┴──────────┴────────────┴────────────┘ │
│                                                │
│ Returns: 1 row found                           │
└────────────────────────────────────────────────┘
```

---

## Component Interaction Diagram

```
┌─────────────────┐
│   index.jsp     │
│                 │
│ Redirect to     │
│ login.jsp       │
└────────┬────────┘
         │
         ▼
    ┌─────────────────────────────────────────┐
    │            login.jsp                    │
    │                                         │
    │ <form action="/login" method="post">   │
    │   Username: <input name="username">     │
    │   Password: <input name="password">     │
    │ </form>                                 │
    │                                         │
    │ Display error if present                │
    └────────┬────────────────────────────────┘
             │ POST to /login
             ▼
        ┌──────────────────────────┐
        │  LoginServlet            │
        │  @WebServlet("/login")   │
        │                          │
        │  doPost():               │
        │  - Get username/password │
        │  - Call UserDAO.auth()   │
        │  - Create session        │
        │  - Redirect to Account   │
        └────┬─────────────────────┘
             │ calls
             ▼
        ┌──────────────────────────┐
        │  UserDAO                 │
        │                          │
        │  authenticate():         │
        │  - Load driver           │
        │  - Get connection        │
        │  - Execute query         │
        │  - Return User or empty  │
        └────┬─────────────────────┘
             │ uses
             ▼
        ┌──────────────────────────┐
        │  mysql-connector JAR     │
        │  (JDBC Driver)           │
        │                          │
        │  Manages MySQL           │
        │  connections             │
        └────┬─────────────────────┘
             │ connects to
             ▼
        ┌──────────────────────────┐
        │  MySQL Database          │
        │  localhost:3306          │
        │  user_master.users       │
        └──────────────────────────┘

         [Returns User object or Optional.empty()]
             │
             ▼
        Back to LoginServlet
        - If User: Create session, redirect
        - If empty: Show error, forward to login
             │
             ├─────────────┬────────────────┐
             │             │                │
             ▼             ▼                ▼
        ┌──────────────┐  [Error]     ┌──────────────────┐
        │UserAccount.jsp│  Message │  │ Back to login.jsp │
        │              │                │ (Show error)     │
        │ [Session OK] │                │                  │
        │              │                └──────────────────┘
        │ Show user:   │
        │ - Welcome    │
        │ - Username   │
        │ - Full name  │
        │ - Logout link│
        └──────┬───────┘
               │ Click Logout
               ▼
        ┌──────────────────────────┐
        │  LogoutServlet           │
        │  @WebServlet("/logout")  │
        │                          │
        │  doGet():                │
        │  - Get session           │
        │  - Invalidate session    │
        │  - Redirect to login     │
        └──────┬───────────────────┘
               │
               ▼
        ┌──────────────────┐
        │ Session cleared  │
        │ Redirect to      │
        │ login.jsp        │
        └──────────────────┘
```

---

## File Dependency Diagram

```
login.jsp
    │
    ├─ calls LoginServlet (/login)
    │       │
    │       ├─ imports User.java
    │       ├─ imports UserDAO.java
    │       │       │
    │       │       ├─ imports User.java
    │       │       ├─ loads db.properties
    │       │       │       │
    │       │       │       └─ jdbc.url, jdbc.user, jdbc.password
    │       │       │
    │       │       └─ uses mysql-connector-java-8.0.33.jar (JDBC)
    │       │           │
    │       │           └─ connects to MySQL database
    │       │
    │       └─ creates HttpSession
    │           └─ stores User object in session
    │
    └─> UserAccount.jsp (on success)
        │
        ├─ retrieves User from session
        ├─ imports User.java
        └─ displays user information

LogoutServlet (/logout)
    │
    ├─ retrieves HttpSession
    └─ invalidates session


pom.xml
    │
    ├─ specifies Maven build
    ├─ defines dependencies:
    │  ├─ javax.servlet-api
    │  └─ mysql-connector-java
    │
    └─ packages into WAR
        │
        └─ WEB-INF/lib/
           └─ mysql-connector-java-8.0.33.jar
```

---

## Database Schema Diagram

```
Database: user_master

Table: users
┌──────────────────────────────────────────────────┐
│ Column Name    │ Type          │ Constraints     │
├──────────────────────────────────────────────────┤
│ id             │ INT           │ PRIMARY KEY     │
│                │               │ AUTO_INCREMENT  │
├──────────────────────────────────────────────────┤
│ username       │ VARCHAR(50)   │ UNIQUE NOT NULL │
├──────────────────────────────────────────────────┤
│ password       │ VARCHAR(255)  │ NOT NULL        │
├──────────────────────────────────────────────────┤
│ first_name     │ VARCHAR(50)   │ NULL OK         │
├──────────────────────────────────────────────────┤
│ last_name      │ VARCHAR(50)   │ NULL OK         │
└──────────────────────────────────────────────────┘

Example Data:
┌────┬──────────┬─────────────┬────────┬──────────┐
│ id │ username │ password    │ first  │ last     │
├────┼──────────┼─────────────┼────────┼──────────┤
│ 1  │ alice    │ password123 │ Alice  │ Anderson │
│ 2  │ bob      │ secret456   │ Bob    │ Smith    │
│ 3  │ charlie  │ mypass789   │ Charlie│ Brown    │
└────┴──────────┴─────────────┴────────┴──────────┘

Query used for login:
┌──────────────────────────────────────────────┐
│ SELECT id, username, first_name, last_name   │
│ FROM users                                    │
│ WHERE username=? AND password=?              │
│                                              │
│ Input parameters:                            │
│ [1] = requested username                     │
│ [2] = requested password                     │
└──────────────────────────────────────────────┘
```

---

## Deployment Structure

```
$TOMCAT_HOME/
│
├── webapps/
│   │
│   └── 92301733043_practical_11_aj/
│       │
│       ├── index.jsp
│       ├── login.jsp
│       ├── UserAccount.jsp
│       │
│       ├── WEB-INF/
│       │   ├── web.xml
│       │   ├── classes/
│       │   │   ├── db.properties
│       │   │   └── org/example/auth/
│       │   │       ├── dao/UserDAO.class
│       │   │       ├── model/User.class
│       │   │       └── servlet/
│       │   │           ├── LoginServlet.class
│       │   │           └── LogoutServlet.class
│       │   │
│       │   └── lib/
│       │       └── mysql-connector-java-8.0.33.jar ← IMPORTANT!
│       │
│       └── META-INF/
│           └── MANIFEST.MF
│
└── logs/
    └── catalina.out (application logs)
```

---

These diagrams should help you understand the complete flow and architecture of the login session demo application.

