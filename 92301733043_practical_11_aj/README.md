# Login Session Demo - Practical 11

## Project Overview

A complete **JDBC-JSP Login and Session Management** demonstration application built with:
- **Framework:** JSP/Servlet
- **Database:** MySQL
- **Build Tool:** Maven
- **Server:** Apache Tomcat
- **Language:** Java

This project demonstrates:
- User authentication against a MySQL database
- Session management and persistence
- Request/Response handling in servlets
- Database connection pooling basics
- JSP form handling and display

---

## Quick Start

### Prerequisites
- Java 8+ installed
- MySQL 5.7+ running on localhost:3306
- Apache Tomcat 9+
- Maven (included in IntelliJ)
- IntelliJ IDEA (or any Java IDE)

### 5-Minute Setup

1. **Create database:**
   ```sql
   CREATE DATABASE user_master;
   USE user_master;
   
   CREATE TABLE users (
     id INT AUTO_INCREMENT PRIMARY KEY,
     username VARCHAR(50) UNIQUE NOT NULL,
     password VARCHAR(255) NOT NULL,
     first_name VARCHAR(50),
     last_name VARCHAR(50)
   );
   
   INSERT INTO users (username, password, first_name, last_name) 
   VALUES ('alice', 'password123', 'Alice', 'Anderson');
   ```

2. **Update `src/main/resources/db.properties`:**
   ```properties
   jdbc.password=your_mysql_password
   ```

3. **Build in IntelliJ:**
   - Right-click `pom.xml` → Maven → Reload
   - Maven panel → Lifecycle → clean
   - Maven panel → Lifecycle → package

4. **Deploy:**
   - Copy `target/92301733043_practical_11_aj.war` to `$TOMCAT_HOME/webapps`
   - Start Tomcat

5. **Test:**
   - Open: `http://localhost:8080/92301733043_practical_11_aj/`
   - Login: alice / password123

---

## Project Structure

```
├── src/
│   ├── main/
│   │   ├── java/org/example/auth/
│   │   │   ├── dao/
│   │   │   │   └── UserDAO.java           (Database authentication)
│   │   │   ├── model/
│   │   │   │   └── User.java              (User data model)
│   │   │   └── servlet/
│   │   │       ├── LoginServlet.java      (Login handler)
│   │   │       └── LogoutServlet.java     (Logout handler)
│   │   ├── resources/
│   │   │   └── db.properties              (Database config)
│   │   └── webapp/
│   │       ├── index.jsp                  (Entry point)
│   │       ├── login.jsp                  (Login form)
│   │       ├── UserAccount.jsp            (User dashboard)
│   │       └── WEB-INF/
│   │           └── web.xml                (Servlet config)
│   └── test/
│       └── java/...
├── pom.xml                                (Maven config)
├── db-init.sql                            (Database setup)
└── [Documentation files]
```

---

## File Documentation

| File | Purpose |
|------|---------|
| `UserDAO.java` | Handles database connections and authentication |
| `User.java` | POJO model for user data with getters/setters |
| `LoginServlet.java` | Processes login requests and manages sessions |
| `LogoutServlet.java` | Handles session invalidation |
| `login.jsp` | Login form UI |
| `UserAccount.jsp` | Protected user dashboard (requires session) |
| `index.jsp` | Application entry point |
| `db.properties` | Database connection credentials |
| `web.xml` | Servlet URL mappings |

---

## How It Works

```
1. User visits application
   ↓
2. index.jsp redirects to login.jsp
   ↓
3. User enters username and password in login form
   ↓
4. Form POSTs to LoginServlet (/login)
   ↓
5. LoginServlet queries database for matching user
   ↓
   ├─ If found:
   │  ├─ Creates HTTP session
   │  ├─ Stores User object in session
   │  └─ Redirects to UserAccount.jsp
   │
   └─ If not found:
      ├─ Sets error message
      └─ Forwards to login.jsp
   ↓
6. UserAccount.jsp displays user info from session
   ↓
7. User clicks Logout link
   ↓
8. LogoutServlet invalidates session and redirects to login
```

---

## Key Features

✅ **User Authentication**
- Validates credentials against MySQL database
- Uses prepared statements (SQL injection safe)

✅ **Session Management**
- Creates session on successful login
- Stores user object in session
- Validates session on protected pages

✅ **Error Handling**
- Invalid login shows error message
- Graceful handling of database errors
- Explicit driver loading with clear error messages

✅ **Logout Functionality**
- Session invalidation
- Session verification before redirects

✅ **Database Integration**
- MySQL JDBC driver included in build
- Configuration file for credentials
- Proper connection management

---

## Documentation

This project includes comprehensive documentation:

1. **`QUICK_START.md`** - 5-minute setup guide
2. **`SETUP_GUIDE.md`** - Detailed configuration and troubleshooting
3. **`TROUBLESHOOTING.md`** - Solutions for common errors
4. **`SOLUTION_SUMMARY.md`** - Complete technical summary

---

## Testing

### Login Credentials
- **Username:** alice
- **Password:** password123

### Test URLs
| URL | Purpose |
|-----|---------|
| `http://localhost:8080/92301733043_practical_11_aj/` | Home (redirects to login) |
| `http://localhost:8080/92301733043_practical_11_aj/login.jsp` | Login page |
| `http://localhost:8080/92301733043_practical_11_aj/logout` | Logout endpoint |

### Manual Testing Checklist
- [ ] Can access login page
- [ ] Login with correct credentials succeeds
- [ ] Login with wrong credentials fails
- [ ] Session persists after login
- [ ] Can't access UserAccount without session
- [ ] Logout clears session
- [ ] Can login again after logout

---

## Technical Stack

```
┌─────────────────────────────────────┐
│  JSP/HTML/CSS (Frontend)            │
├─────────────────────────────────────┤
│  Servlet (Java Backend)             │
├─────────────────────────────────────┤
│  JDBC + MySQL Connector             │
├─────────────────────────────────────┤
│  Apache Tomcat (Server)             │
├─────────────────────────────────────┤
│  MySQL (Database)                   │
└─────────────────────────────────────┘
```

### Dependencies
- **java.servlet** (v4.0.1) - Servlet API
- **mysql-connector-java** (v8.0.33) - JDBC Driver
- **junit** (v3.8.1) - Testing

---

## What This Teaches

This is an excellent learning project for:
- ✅ JDBC database connectivity
- ✅ Servlet request/response handling
- ✅ HTTP session management
- ✅ MVC pattern basics
- ✅ DAO (Data Access Object) pattern
- ✅ Maven project structure
- ✅ JSP templating
- ✅ Form handling and validation
- ✅ SQL queries with PreparedStatement
- ✅ Tomcat deployment

---

## Common Issues

### "No suitable driver found"
**Solution:** Run Maven package to rebuild WAR with MySQL driver included.
See `TROUBLESHOOTING.md` for detailed solutions.

### "Invalid username or password"
**Solution:** Verify user exists in database and credentials match exactly.

### "Cannot get a connection"
**Solution:** Ensure MySQL is running and credentials are correct in db.properties.

---

## Production Improvements

This is a **learning/demo** project. For production:

1. **Security:**
   - Use password hashing (bcrypt)
   - Add CSRF protection
   - Add HTTPS/TLS
   - Input validation & sanitization

2. **Performance:**
   - Connection pooling (HikariCP)
   - Query optimization
   - Caching

3. **Features:**
   - User registration
   - Password reset
   - Two-factor authentication
   - Audit logging

4. **Scalability:**
   - Database replication
   - Load balancing
   - Session clustering

---

## Troubleshooting

If you encounter issues, follow these steps:

1. **Check the logs:** `$TOMCAT_HOME/logs/catalina.out`
2. **Verify database:** `SELECT * FROM users;`
3. **Test credentials:** mysql -u root -p
4. **Review config:** Check db.properties file
5. **Rebuild project:** Maven clean → package
6. **Check WAR contents:** Should contain mysql-connector JAR

See `TROUBLESHOOTING.md` for detailed error solutions.

---

## Support

For detailed help:
- **Setup issues:** See `SETUP_GUIDE.md`
- **Runtime errors:** See `TROUBLESHOOTING.md`
- **Overall summary:** See `SOLUTION_SUMMARY.md`

---

## License & Attribution

This is a practical learning exercise for JDBC-JSP demonstration.

---

**Happy coding! 🚀**

Last Updated: April 2026
