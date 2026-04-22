# 🎯 ACTION PLAN - Fix Login Error Right Now

Your error: **"Invalid username or password"**

## What To Do (In Order)

### ✅ ACTION 1: Set Up Database (3 minutes)

**In MySQL:**

1. Open MySQL Command Prompt:
   ```powershell
   mysql -h localhost -u root -p
   # Enter your MySQL password
   ```

2. Run the setup SQL:
   ```
   File: setup-database.sql (in project root)
   Open it and copy ALL the SQL code
   Paste into MySQL prompt
   ```

   OR manually execute:
   ```sql
   CREATE DATABASE IF NOT EXISTS user_master;
   USE user_master;
   DROP TABLE IF EXISTS users;
   CREATE TABLE users (id INT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(50) UNIQUE NOT NULL, password VARCHAR(255) NOT NULL, first_name VARCHAR(50), last_name VARCHAR(50));
   INSERT INTO users (username, password, first_name, last_name) VALUES ('alice', 'password123', 'Alice', 'Anderson');
   SELECT * FROM users;
   ```

3. **Verify:** You should see 1 row with alice/password123

### ✅ ACTION 2: Update Configuration (1 minute)

**In IntelliJ:**

1. Open: `src/main/resources/db.properties`
2. Find line 4: `jdbc.password=yourpassword`
3. Replace `yourpassword` with your actual MySQL root password
4. Save file (Ctrl+S)

### ✅ ACTION 3: Rebuild Project (5-10 minutes)

**In IntelliJ:**

1. Right-click `pom.xml`
2. Select: **Maven → Reload project**
3. Open Maven panel: **View → Tool Windows → Maven**
4. Expand your project
5. Expand: **Lifecycle**
6. Double-click: **clean**
   - Wait for: "BUILD SUCCESS"
7. Double-click: **package**
   - Wait for: "BUILD SUCCESS"
   - Result: `target/92301733043_practical_11_aj.war` created

### ✅ ACTION 4: Redeploy to Tomcat (2 minutes)

1. Stop Tomcat (if running)
2. Navigate to: `$TOMCAT_HOME/webapps`
3. Delete old deployment:
   - Delete: `92301733043_practical_11_aj.war` (if exists)
   - Delete: `92301733043_practical_11_aj/` folder (if exists)
4. Copy new WAR file:
   - From: `target/92301733043_practical_11_aj.war`
   - To: `$TOMCAT_HOME/webapps`
5. Start Tomcat
6. Wait for message: "Server startup in X ms"

### ✅ ACTION 5: Test Login (2 minutes)

1. Open browser: `http://localhost:8080/92301733043_practical_11_aj/`
2. You should see: **Login Form**
3. Enter:
   - Username: `alice`
   - Password: `password123`
4. Click: **Login**
5. Expected result: **User Dashboard with "Welcome, Alice!"**

✅ **DONE! You should now see the user account page!**

---

## If It Still Doesn't Work

### Quick Debug (2 minutes)

1. Check database again:
   ```sql
   USE user_master;
   SELECT * FROM users;
   ```
   - Should show alice row
   - If empty → Run SQL setup again

2. Check db.properties:
   ```
   File: src/main/resources/db.properties
   Line 4: Is password correct?
   ```
   - Test manually: `mysql -u root -p` with that password
   - Should connect without error

3. Check Tomcat logs:
   ```
   File: $TOMCAT_HOME/logs/catalina.out
   Search for: "ERROR" or "SQLException"
   ```

4. Check browser console:
   - Press F12 in browser
   - Look for error messages

### If Still Stuck

See detailed guides:
- `QUICK_LOGIN_FIX.md` - Quick reference
- `FIX_INVALID_LOGIN.md` - Detailed troubleshooting
- `TROUBLESHOOTING.md` - All error solutions

---

## ⏱️ Total Time

- Setup database: 3 min
- Update config: 1 min
- Rebuild: 10 min
- Redeploy: 2 min
- Test: 2 min

**Total: ~20 minutes**

✅ After these steps, login should work!

---

## 🎯 Success Indicators

When it's working, you'll see:

✅ Application loads at: `http://localhost:8080/92301733043_practical_11_aj/`
✅ Login page displays
✅ You can enter username/password
✅ After clicking login: redirects to user dashboard
✅ Dashboard shows: "Welcome, Alice!"
✅ Dashboard displays: Username and full name
✅ Session persists: Page refresh keeps you logged in
✅ Logout works: Clicking logout redirects to login page

---

## 📝 Files You Need

| File | Purpose |
|------|---------|
| setup-database.sql | SQL to create database/user |
| QUICK_LOGIN_FIX.md | Quick reference guide |
| FIX_INVALID_LOGIN.md | Detailed troubleshooting |
| TROUBLESHOOTING.md | All error solutions |

---

## 💡 Most Important

**The most common cause of "Invalid login" is:**
❌ Database user alice doesn't exist

**Fix:**
✅ Run setup-database.sql

**That fixes 80% of login issues!**

---

Good luck! 🚀 Let me know if you need help with any step.
