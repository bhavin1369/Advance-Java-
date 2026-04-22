# ⚡ QUICK FIX - Invalid Login Error (5 Minutes)

## The Problem
Login says "Invalid username or password" for alice/password123

## The Most Common Cause
**Database user 'alice' doesn't exist or password doesn't match**

---

## 🚀 QUICK FIX (Do This Right Now)

### 1. Open MySQL Command Line
```powershell
mysql -h localhost -u root -p
# Enter your MySQL password
```

### 2. Copy & Paste This (All At Once)
```sql
CREATE DATABASE IF NOT EXISTS user_master;
USE user_master;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50)
);

INSERT INTO users (username, password, first_name, last_name) 
VALUES ('alice', 'password123', 'Alice', 'Anderson');

SELECT * FROM users;
```

### 3. Verify Output
You should see:
```
id=1, username=alice, password=password123, first_name=Alice, last_name=Anderson
```

### 4. Update db.properties
Edit: `src/main/resources/db.properties`

Line 4:
```properties
jdbc.password=YOUR_MYSQL_PASSWORD
```

Replace `YOUR_MYSQL_PASSWORD` with your actual MySQL root password

### 5. Rebuild & Redeploy
In IntelliJ:
```
Right-click pom.xml → Maven → Reload project
Maven panel → clean (double-click)
Maven panel → package (double-click)
Wait for: BUILD SUCCESS
Copy: target/92301733043_practical_11_aj.war to Tomcat's webapps
Restart Tomcat
```

### 6. Test
Open: `http://localhost:8080/92301733043_practical_11_aj/`
Login: alice / password123

✅ **It should work now!**

---

## If Still Not Working

### Check 1: Verify User in Database
```sql
USE user_master;
SELECT * FROM users WHERE username='alice';
```

**If empty:** User doesn't exist - run Step 2 SQL again

**If exists:** Go to Check 2

### Check 2: Verify Password Matches
```sql
USE user_master;
SELECT * FROM users WHERE username='alice' AND password='password123';
```

**If empty:** Password doesn't match exactly
- Check for SPACES before/after
- Username and password are CASE-SENSITIVE
- Both must be exact

**If row returned:** Go to Check 3

### Check 3: Verify db.properties Password
Edit: `src/main/resources/db.properties`

Is line 4 correct?
```properties
jdbc.password=YOUR_ACTUAL_PASSWORD
```

Try logging into MySQL manually:
```powershell
mysql -h localhost -u root -p
# Does it accept your password?
```

If MySQL rejects password → password in db.properties is wrong

### Check 4: Check Tomcat Logs
Open: `$TOMCAT_HOME/logs/catalina.out`

Search for "SQLException" or "ERROR"

Common errors:
- "No suitable driver" → Run Maven package again
- "Communications link failure" → MySQL not running
- "Access denied" → Wrong password in db.properties
- "Unknown database" → Database not created

---

## ✅ Before & After Checklist

**BEFORE LOGIN:**
- [ ] MySQL is running (can connect with password)
- [ ] Database user_master exists
- [ ] Table users exists
- [ ] User alice with password123 exists
- [ ] db.properties has your MySQL password
- [ ] Project rebuilt with Maven
- [ ] WAR redeployed to Tomcat
- [ ] Tomcat restarted

**AFTER LOGIN:**
- [ ] Application loads
- [ ] Login page displays
- [ ] Can submit form
- [ ] User dashboard appears
- [ ] Shows "Welcome, Alice!"

---

## 🎯 The 80/20 Fix

**80% of "Invalid login" errors are caused by:**

1. User not in database (40%)
   - Fix: Run the SQL script in Step 2

2. Wrong password in db.properties (30%)
   - Fix: Update with your actual MySQL password

3. Not rebuilt/redeployed (10%)
   - Fix: Maven rebuild and restart Tomcat

**Try these 3 fixes first!**

---

## Questions?

See detailed guide: `FIX_INVALID_LOGIN.md`
See troubleshooting: `TROUBLESHOOTING.md`
