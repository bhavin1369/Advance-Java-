# 🔧 Fix "Invalid Username or Password" Error

## Quick Fix (5 minutes)

### Problem
When you try to login with `alice / password123`, you get "Invalid username or password" error.

### Root Causes
1. ❌ Database user doesn't exist
2. ❌ Password doesn't match exactly
3. ❌ Database wasn't created properly
4. ❌ Wrong database credentials in db.properties
5. ❌ Database connection failed silently

---

## Solution - Follow These Steps

### STEP 1: Verify MySQL is Running
```powershell
# Open Command Prompt or PowerShell
mysql -h localhost -u root -p
# Enter your MySQL password
```

If you get "ERROR 2003" or cannot connect:
- MySQL is NOT running
- Start MySQL service and try again

### STEP 2: Check if Database Exists
```sql
-- In MySQL prompt:
SHOW DATABASES;
```

**Expected Output:** Should list `user_master` database

If NOT listed:
```sql
CREATE DATABASE user_master;
```

### STEP 3: Check if Table Exists
```sql
-- In MySQL prompt:
USE user_master;
SHOW TABLES;
```

**Expected Output:** Should show `users` table

If NOT listed, create it:
```sql
USE user_master;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50)
);
```

### STEP 4: Check if Demo User Exists
```sql
USE user_master;
SELECT * FROM users;
```

**Expected Output:** Should show alice with password123

If NO rows (empty table):
```sql
INSERT INTO users (username, password, first_name, last_name) 
VALUES ('alice', 'password123', 'Alice', 'Anderson');
```

### STEP 5: Verify Exact Credentials
```sql
USE user_master;
SELECT * FROM users WHERE username='alice' AND password='password123';
```

**Expected Output:** 1 row with:
```
id: 1
username: alice
password: password123
first_name: Alice
last_name: Anderson
```

If NO rows returned:
- Password doesn't match exactly
- Check for leading/trailing spaces
- Both username and password are case-sensitive

### STEP 6: Verify Database Connection in Application

Edit: `src/main/resources/db.properties`

Verify these exact lines:
```properties
jdbc.url=jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
jdbc.user=root
jdbc.password=YOUR_MYSQL_PASSWORD
```

**Important:** Replace `YOUR_MYSQL_PASSWORD` with your actual MySQL root password

### STEP 7: Rebuild and Redeploy
```
In IntelliJ:
1. Right-click pom.xml → Maven → Reload
2. Maven panel → Lifecycle → clean (double-click)
3. Maven panel → Lifecycle → package (double-click)
4. Wait for "BUILD SUCCESS"
5. Copy target/92301733043_practical_11_aj.war to Tomcat's webapps
6. Restart Tomcat
```

### STEP 8: Test Login
1. Open: `http://localhost:8080/92301733043_practical_11_aj/`
2. Login with:
   - Username: **alice** (exactly)
   - Password: **password123** (exactly)
3. Click **Login**

---

## 🔍 Debugging - If Still Not Working

### Check Tomcat Logs
```
File: $TOMCAT_HOME/logs/catalina.out

Search for:
- "SQLException"
- "ClassNotFoundException"
- "No suitable driver"
- "Communications link failure"
```

### Enable Debug Mode in UserDAO

Edit: `src/main/java/org/example/auth/dao/UserDAO.java`

Find the `authenticate` method and add debug output:

```java
public Optional<User> authenticate(String username, String password) {
    System.out.println("=== DEBUG ===");
    System.out.println("Attempting login with:");
    System.out.println("Username: [" + username + "]");
    System.out.println("Password: [" + password + "]");
    System.out.println("JDBC URL: " + jdbcUrl);
    System.out.println("JDBC User: " + jdbcUser);
    System.out.println("===============");
    
    // ... rest of method
}
```

After adding this, rebuild and redeploy, then check Tomcat logs for the output.

### Test Database Connection Directly

Create a test Java file to verify connection:

```java
import java.sql.*;

public class TestConnection {
    public static void main(String[] args) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root",
                "YOUR_PASSWORD"
            );
            System.out.println("Connected successfully!");
            
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM users");
            while (rs.next()) {
                System.out.println(rs.getString("username") + " : " + rs.getString("password"));
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

---

## ✅ Verification Checklist

Before trying to login again, verify ALL of these:

- [ ] MySQL is running
- [ ] Database `user_master` exists
- [ ] Table `users` exists
- [ ] User `alice` exists with password `password123`
- [ ] No leading/trailing spaces in username or password
- [ ] `db.properties` has correct MySQL password
- [ ] Project rebuilt with Maven
- [ ] WAR redeployed to Tomcat
- [ ] Tomcat restarted
- [ ] No errors in Tomcat logs

---

## 💡 Common Issues & Fixes

| Issue | Fix |
|-------|-----|
| "Communications link failure" | MySQL not running |
| "Access denied for user" | Wrong password in db.properties |
| "Unknown database" | Database not created |
| "Table doesn't exist" | Table not created |
| "Still saying invalid creds" | User alice not inserted or password mismatch |

---

## 📝 Complete SQL Script (Run All At Once)

If you want to set up everything from scratch:

```sql
-- Create database
CREATE DATABASE IF NOT EXISTS user_master;
USE user_master;

-- Drop existing table (if you want to start fresh)
DROP TABLE IF EXISTS users;

-- Create table
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50)
);

-- Insert demo users
INSERT INTO users (username, password, first_name, last_name) VALUES 
('alice', 'password123', 'Alice', 'Anderson'),
('bob', 'secret456', 'Bob', 'Smith'),
('charlie', 'mypass789', 'Charlie', 'Brown');

-- Verify data was inserted
SELECT * FROM users;
```

After running this script, try logging in with alice/password123.

---

## 🎯 Next Steps

1. Follow STEP 1-8 above exactly as written
2. Test login with alice/password123
3. If still not working, enable debug mode and check Tomcat logs
4. Compare your database data with expected values above

**In 10 minutes, it should work!**

See TROUBLESHOOTING.md for more detailed error solutions.
