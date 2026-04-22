# Complete Troubleshooting Checklist

## Pre-Deployment Checklist

### Database
- [ ] MySQL server is running on `localhost:3306`
- [ ] Database `user_master` exists
- [ ] Table `users` exists with columns: id, username, password, first_name, last_name
- [ ] Demo user 'alice' with password 'password123' exists in database
- [ ] Verified: `SELECT * FROM users;` returns data

### Configuration
- [ ] `src/main/resources/db.properties` has correct MySQL password
- [ ] Connection string is: `jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`
- [ ] No spaces or special characters in database credentials

### Build
- [ ] Maven dependencies reloaded in IntelliJ
- [ ] `mvn clean` executed successfully
- [ ] `mvn package` executed successfully
- [ ] WAR file created: `target/92301733043_practical_11_aj.war`
- [ ] WAR contains: `WEB-INF/lib/mysql-connector-java-8.0.33.jar`

**To verify WAR contents:**
```powershell
# Extract and check
cd target
jar -tf 92301733043_practical_11_aj.war | findstr "mysql-connector"
```

### Deployment
- [ ] Tomcat is not running during file copy
- [ ] Old WAR removed from `$TOMCAT_HOME/webapps`
- [ ] New WAR copied to `$TOMCAT_HOME/webapps`
- [ ] Tomcat started
- [ ] Application extracted to `$TOMCAT_HOME/webapps/92301733043_practical_11_aj/`

---

## Runtime Troubleshooting

### Testing Steps

1. **Check Tomcat Started:**
   ```powershell
   # Tomcat console should show:
   # "Server startup in X ms"
   ```

2. **Test Application Access:**
   - Open: `http://localhost:8080/92301733043_practical_11_aj/`
   - Expected: Redirect to login page
   - Check: Browser shows login form

3. **Test Database Connection:**
   - Enter: username `alice`, password `password123`
   - Click: Login
   - Check: Tomcat logs for errors

4. **Verify Session:**
   - After login, URL should show UserAccount.jsp
   - Should display: "Welcome, Alice!"
   - Should show: Username and full name
   - Should have: Logout link

5. **Test Logout:**
   - Click: Logout link
   - Expected: Redirected to login page
   - Verify: Session cleared (can't go back to UserAccount without logging in)

---

## Error Messages & Solutions

### ❌ "No suitable driver found for jdbc:mysql://..."

**Root Cause:** MySQL JDBC driver JAR not in classpath

**Solutions:**
1. **Verify WAR contents:**
   ```powershell
   jar -tf target/92301733043_practical_11_aj.war | findstr mysql
   ```
   Should show: `WEB-INF/lib/mysql-connector-java-8.0.33.jar`

2. **If missing, rebuild:**
   ```
   Maven → clean → package
   ```

3. **Verify pom.xml has dependency:**
   ```xml
   <dependency>
       <groupId>mysql</groupId>
       <artifactId>mysql-connector-java</artifactId>
       <version>8.0.33</version>
   </dependency>
   ```

---

### ❌ "Invalid username or password"

**Root Cause:** Authentication failed

**Check:**
1. User exists in database:
   ```sql
   SELECT * FROM users WHERE username='alice';
   ```
   Should return 1 row

2. Password matches exactly:
   ```sql
   SELECT * FROM users WHERE username='alice' AND password='password123';
   ```
   Should return 1 row

3. Check for leading/trailing spaces in credentials

4. Enable SQL logging in UserDAO to debug:
   ```java
   System.out.println("Query: " + sql);
   System.out.println("Username: [" + username + "]");
   System.out.println("Password: [" + password + "]");
   ```

---

### ❌ "Communications link failure"

**Root Cause:** Cannot connect to MySQL server

**Check:**
1. MySQL is running:
   ```powershell
   mysql -h localhost -u root -p
   ```

2. Correct port (default 3306):
   ```powershell
   # Check if MySQL listening
   netstat -ano | findstr :3306
   ```

3. Correct credentials:
   ```powershell
   mysql -h localhost -u root -pYOUR_PASSWORD
   ```

4. Firewall not blocking localhost:3306

5. Check db.properties is correct

---

### ❌ "Cannot find database"

**Root Cause:** Database doesn't exist or connection string wrong

**Fix:**
1. Create database:
   ```sql
   CREATE DATABASE user_master;
   ```

2. Verify db.properties URL is exactly:
   ```
   jdbc.url=jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
   ```

3. Redeploy WAR

---

### ❌ "Session not persisting"

**Root Cause:** Session lost between requests

**Check:**
1. Browser cookies enabled
2. Same browser session (not incognito)
3. Session timeout not exceeded
4. Tomcat JSESSIONID cookie set

**Debug:**
- Check browser Developer Tools → Application → Cookies
- Should see: `JSESSIONID=<random_value>`

---

### ❌ "Compile errors in IDE"

**Root Cause:** Dependencies not resolved

**Fix:**
1. Right-click `pom.xml` → **Maven → Reload project**
2. **File → Invalidate Caches → Invalidate and Restart**
3. Wait for re-indexing to complete
4. Run Maven clean and package again

---

## Tomcat Logs

Logs location: `$TOMCAT_HOME/logs/catalina.out`

**Check logs for:**
```
1. SEVERE errors
2. ClassNotFoundException for mysql-connector
3. SQLException for database issues
4. NullPointerException for null references
```

Example commands:
```powershell
# Windows - View last 50 lines
Get-Content "$env:CATALINA_HOME\logs\catalina.out" -Tail 50

# Search for errors
Select-String "ERROR|Exception" "$env:CATALINA_HOME\logs\catalina.out"
```

---

## Network Debugging

**Verify localhost resolution:**
```powershell
ping localhost          # Should be 127.0.0.1
telnet localhost 3306  # Should connect to MySQL
telnet localhost 8080  # Should connect to Tomcat
```

---

## IDE Debugging

**In IntelliJ, to debug:**
1. Set breakpoint in LoginServlet.java line 24
2. **Run → Debug 'Tomcat Server'**
3. Submit login form
4. Execution pauses at breakpoint
5. Inspect variables:
   - `username` - should be "alice"
   - `password` - should be "password123"
   - `userOpt` - should contain User object

---

## Final Verification Script

Create this as `test.sql` and run to verify everything:

```sql
USE user_master;

-- Check table structure
DESCRIBE users;

-- Check data
SELECT * FROM users;

-- Verify demo user
SELECT * FROM users WHERE username='alice' AND password='password123';

-- Count total users
SELECT COUNT(*) FROM users;
```

---

## Contact Support

If still having issues:
1. Provide full error stack trace from Tomcat logs
2. Verify all checklist items above
3. Check MySQL credentials are correct
4. Ensure MySQL version is 5.7+ or 8.0+
5. Verify Java version: `java -version` (should be 8+)

