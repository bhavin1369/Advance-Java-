# Setup Verification Checklist

Use this checklist to verify every component is set up correctly.

---

## ✅ Database Setup

- [ ] MySQL is installed and running
- [ ] Can connect to MySQL: `mysql -u root -p`
- [ ] Database `user_master` exists: `SHOW DATABASES;`
- [ ] Table `users` exists: `USE user_master; SHOW TABLES;`
- [ ] Table has correct columns:
  ```sql
  USE user_master;
  DESCRIBE users;
  ```
  Should show: id, username, password, first_name, last_name
  
- [ ] Demo user exists:
  ```sql
  SELECT * FROM users WHERE username='alice';
  ```
  Should return 1 row with password='password123'

---

## ✅ Java Project Configuration

- [ ] Java installed: `java -version` shows 8+
- [ ] IntelliJ IDEA open with project
- [ ] Project uses Maven: `pom.xml` exists
- [ ] pom.xml contains MySQL driver dependency:
  ```xml
  <dependency>
      <groupId>mysql</groupId>
      <artifactId>mysql-connector-java</artifactId>
      <version>8.0.33</version>
  </dependency>
  ```

---

## ✅ Source Code

### UserDAO.java
- [ ] Located at: `src/main/java/org/example/auth/dao/UserDAO.java`
- [ ] Contains: `Class.forName("com.mysql.cj.jdbc.Driver");`
- [ ] Connection string includes SSL/timezone:
  ```
  jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
  ```
- [ ] Has authenticate method returning `Optional<User>`

### LoginServlet.java
- [ ] Located at: `src/main/java/org/example/auth/servlet/LoginServlet.java`
- [ ] Has @WebServlet annotation with `/login` URL pattern
- [ ] Implements doPost and doGet methods
- [ ] Creates session on successful login

### User.java
- [ ] Located at: `src/main/java/org/example/auth/model/User.java`
- [ ] Implements Serializable interface
- [ ] Has getters/setters for all fields

### LogoutServlet.java
- [ ] Located at: `src/main/java/org/example/auth/servlet/LogoutServlet.java`
- [ ] Invalidates session in doGet method

---

## ✅ Web Files (JSP)

### login.jsp
- [ ] Located at: `src/main/webapp/login.jsp`
- [ ] Contains login form with username and password fields
- [ ] Form POSTs to `<%= request.getContextPath() %>/login`
- [ ] Displays error message if present

### UserAccount.jsp
- [ ] Located at: `src/main/webapp/UserAccount.jsp`
- [ ] Checks for session and redirects if not found
- [ ] Displays user information from session
- [ ] Shows logout link

### index.jsp
- [ ] Located at: `src/main/webapp/index.jsp`
- [ ] Redirects to `/login.jsp`

---

## ✅ Configuration Files

### db.properties
- [ ] Located at: `src/main/resources/db.properties`
- [ ] Contains:
  ```properties
  jdbc.url=jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
  jdbc.user=root
  jdbc.password=<YOUR_MYSQL_PASSWORD>
  ```
- [ ] Password matches your MySQL root password

### web.xml
- [ ] Located at: `src/main/webapp/WEB-INF/web.xml`
- [ ] Contains servlet mappings for LoginServlet and LogoutServlet

---

## ✅ Maven Build

### In IntelliJ IDE

1. [ ] Right-click `pom.xml`
2. [ ] Select **Maven** → **Reload project**
3. [ ] Wait for dependencies to download (watch bottom status bar)
4. [ ] Open Maven tool window: **View** → **Tool Windows** → **Maven**
5. [ ] Expand project → **Lifecycle**
6. [ ] Double-click **clean**
7. [ ] Wait for completion ("BUILD SUCCESS" message)
8. [ ] Double-click **package**
9. [ ] Wait for completion ("BUILD SUCCESS" message)

### Verify Build Output

- [ ] File created: `target/92301733043_practical_11_aj.war`
- [ ] WAR file size > 5 MB (contains MySQL driver)
- [ ] Check WAR contents for MySQL driver:
  ```powershell
  cd target
  jar -tf 92301733043_practical_11_aj.war | findstr mysql
  ```
  Should show: `WEB-INF/lib/mysql-connector-java-8.0.33.jar`

---

## ✅ Tomcat Setup

### Tomcat Installation
- [ ] Apache Tomcat 9 installed
- [ ] Located at: `$TOMCAT_HOME` (e.g., `C:\tomcat` or `D:\apache-tomcat-9`)
- [ ] Port 8080 is available (not blocked by firewall)
- [ ] Can start Tomcat without errors

### Prepare Deployment
- [ ] Copy `target/92301733043_practical_11_aj.war` to `$TOMCAT_HOME/webapps/`
- [ ] Old deployment cleaned up:
  - [ ] No old `92301733043_practical_11_aj.war` in webapps
  - [ ] No old `92301733043_practical_11_aj/` folder in webapps

### Start Tomcat
- [ ] Start Tomcat (command line or IDE)
- [ ] Wait for startup: "Server startup in XXX ms" message
- [ ] Check logs: `$TOMCAT_HOME/logs/catalina.out`
- [ ] No ERROR messages in logs

---

## ✅ Runtime Testing

### Access Application
- [ ] Browser can access: `http://localhost:8080/92301733043_practical_11_aj/`
- [ ] Automatically redirects to login page
- [ ] Login form displays correctly

### Test Login
- [ ] Enter username: `alice`
- [ ] Enter password: `password123`
- [ ] Click **Login**
- [ ] Page redirects to UserAccount
- [ ] Shows: "Welcome, Alice!"
- [ ] Shows: Username field with "alice"
- [ ] Shows: Full name field with "Alice Anderson"

### Test Session
- [ ] Refresh page (UserAccount.jsp) - stays on same page
- [ ] Session persists across requests
- [ ] Can navigate around without re-logging in

### Test Logout
- [ ] Click **Logout** link
- [ ] Redirects to login page
- [ ] Session cleared (confirmed in Tomcat logs)
- [ ] Cannot directly access UserAccount.jsp - redirects to login

### Test Failed Login
- [ ] Enter wrong username or password
- [ ] See error message: "Invalid username or password"
- [ ] Stays on login page
- [ ] Can try again

---

## ✅ Documentation

- [ ] README.md exists and readable
- [ ] QUICK_START.md exists
- [ ] SETUP_GUIDE.md exists
- [ ] TROUBLESHOOTING.md exists
- [ ] SOLUTION_SUMMARY.md exists

---

## ✅ Database Contents

Verify your database has the correct data:

```sql
USE user_master;

-- Check table structure
DESCRIBE users;

-- Expected output:
-- id          | int(11)     | AUTO_INCREMENT
-- username    | varchar(50) | UNIQUE NOT NULL
-- password    | varchar(255)| NOT NULL
-- first_name  | varchar(50) | nullable
-- last_name   | varchar(50) | nullable

-- Check data
SELECT * FROM users;

-- Expected output (at minimum):
-- 1 | alice | password123 | Alice | Anderson
```

---

## ✅ File Permissions

- [ ] All source files are readable
- [ ] All JSP files are readable
- [ ] db.properties is readable
- [ ] Tomcat has write permission to `work/` and `temp/` directories

---

## 🔍 Troubleshooting Quick Check

If something fails:

1. [ ] Check Tomcat logs: `tail -f $TOMCAT_HOME/logs/catalina.out`
2. [ ] Verify MySQL is running: `mysql -u root -p` (can connect)
3. [ ] Check credentials: Verify db.properties password matches MySQL
4. [ ] Verify database: `USE user_master; SELECT COUNT(*) FROM users;`
5. [ ] Check WAR contents: Verify mysql-connector JAR is included
6. [ ] Rebuild if needed: Maven clean → package → redeploy
7. [ ] Review troubleshooting guide: See `TROUBLESHOOTING.md`

---

## 📊 Sign-Off Checklist

When ALL items above are checked:

- [ ] Database is set up and contains demo user
- [ ] Java project builds successfully with Maven
- [ ] WAR file contains MySQL driver JAR
- [ ] Tomcat deployment successful
- [ ] Application accessible at `http://localhost:8080/92301733043_practical_11_aj/`
- [ ] Login works with correct credentials
- [ ] Session persists across page loads
- [ ] Logout clears session
- [ ] All documentation reviewed

---

**✅ Your application is ready to use!**

If you need help, refer to the corresponding documentation:
- Quick questions: `QUICK_START.md`
- Setup issues: `SETUP_GUIDE.md`
- Errors: `TROUBLESHOOTING.md`
- Full details: `SOLUTION_SUMMARY.md`

