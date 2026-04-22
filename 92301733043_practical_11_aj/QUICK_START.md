# Quick Start - Login Demo App

## 1️⃣ Database Setup

Run this SQL in phpMyAdmin or MySQL command line:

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

## 2️⃣ Configure Database Connection

Edit: `src/main/resources/db.properties`

```properties
jdbc.url=jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
jdbc.user=root
jdbc.password=your_mysql_password
```

## 3️⃣ Build Project

In IntelliJ:
1. Right-click `pom.xml` → **Maven → Reload project**
2. **View → Tool Windows → Maven**
3. **Lifecycle → clean** (double-click)
4. **Lifecycle → package** (double-click)

**Result:** `target/92301733043_practical_11_aj.war` created

## 4️⃣ Deploy to Tomcat

1. Copy WAR file to Tomcat's `webapps` folder
2. Start Tomcat
3. Open: `http://localhost:8080/92301733043_practical_11_aj/`

## 5️⃣ Login

- Username: `alice`
- Password: `password123`

---

## URL Endpoints

| Page | URL |
|------|-----|
| Home | `/92301733043_practical_11_aj/` |
| Login | `/92301733043_practical_11_aj/login.jsp` |
| User Account | `/92301733043_practical_11_aj/UserAccount.jsp` |
| Logout | `/92301733043_practical_11_aj/logout` |

---

## What Was Fixed

✅ Added explicit MySQL driver loading in UserDAO
✅ Fixed JDBC connection string with SSL/timezone parameters
✅ Created proper login form (login.jsp)
✅ Created user dashboard (UserAccount.jsp)
✅ Session management implemented
✅ Logout functionality added
✅ Improved error messages

---

## Common Issues & Fixes

| Issue | Fix |
|-------|-----|
| "No suitable driver found" | Run Maven package to build WAR with MySQL driver |
| "Invalid username or password" | Verify user exists in database |
| "Cannot get a connection" | Ensure MySQL is running, check db.properties |
| Session not working | Clear browser cookies, check Tomcat logs |

