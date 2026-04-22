# Login Session Demo - Setup & Troubleshooting Guide

## Issue: "No suitable driver found for jdbc:mysql://localhost:3306/user_master"

This error occurs when the MySQL JDBC driver JAR is not available in your application's classpath at runtime.

---

## Solution Steps

### Step 1: Ensure MySQL Database is Set Up

1. Open phpMyAdmin or MySQL command line
2. Create the database and table by running:

```sql
CREATE DATABASE IF NOT EXISTS user_master;
USE user_master;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50)
);

-- Insert demo user
INSERT INTO users (username, password, first_name, last_name) 
VALUES ('alice', 'password123', 'Alice', 'Anderson')
ON DUPLICATE KEY UPDATE username=username;
```

**Demo Credentials:**
- Username: `alice`
- Password: `password123`

---

### Step 2: Update Database Configuration

Edit `src/main/resources/db.properties`:

```properties
jdbc.url=jdbc:mysql://localhost:3306/user_master?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
jdbc.user=root
jdbc.password=<YOUR_MYSQL_PASSWORD>
```

Replace `<YOUR_MYSQL_PASSWORD>` with your actual MySQL root password.

---

### Step 3: Build the Project in IntelliJ

1. **Open your project in IntelliJ IDEA**

2. **Reload Maven dependencies:**
   - Right-click on `pom.xml` 
   - Select **Maven → Reload project**
   - Wait for Maven to download all dependencies (including MySQL driver)

3. **Build the project:**
   - Go to **View → Tool Windows → Maven** (or press Alt+M)
   - Expand your project folder
   - Expand **Lifecycle**
   - Double-click **clean** (wait for it to complete)
   - Double-click **package** (this creates the WAR file with all dependencies)

4. **Verify the build:**
   - Check that `target/92301733043_practical_11_aj.war` was created
   - The WAR file should contain `WEB-INF/lib/mysql-connector-java-8.0.33.jar`

---

### Step 4: Deploy to Tomcat

1. **Stop Tomcat** (if running)

2. **Undeploy old application:**
   - Delete any old deployment from Tomcat's `webapps` folder
   - Or use Tomcat manager to undeploy

3. **Deploy the new WAR:**
   - Copy `target/92301733043_practical_11_aj.war` to Tomcat's `webapps` folder
   - Or use smart Tomcat plugin in IntelliJ

4. **Start Tomcat**

---

### Step 5: Test the Application

1. Open browser: `http://localhost:8080/92301733043_practical_11_aj/`
2. You should be redirected to the login page
3. Enter credentials:
   - Username: `alice`
   - Password: `password123`
4. Click **Login**
5. You should see the welcome page with session data

---

## Application Flow

```
index.jsp (redirects to login)
    ↓
login.jsp (login form)
    ↓
LoginServlet (validates credentials against DB)
    ↓
    ├─→ Valid: Sets session and redirects to UserAccount.jsp
    └─→ Invalid: Shows error and returns to login.jsp
    ↓
UserAccount.jsp (displays user info, requires session)
    ↓
LogoutServlet (/logout link)
    ↓
login.jsp (session cleared)
```

---

## Project Structure

```
src/main/java/org/example/auth/
├── model/
│   └── User.java           (User data model)
├── dao/
│   └── UserDAO.java        (Database access - handles authentication)
└── servlet/
    ├── LoginServlet.java   (Handles login requests)
    └── LogoutServlet.java  (Handles logout requests)

src/main/webapp/
├── index.jsp               (Entry point - redirects to login)
├── login.jsp               (Login form)
├── UserAccount.jsp         (Protected user dashboard)
└── WEB-INF/
    └── web.xml             (Servlet configuration)

src/main/resources/
└── db.properties           (Database connection settings)
```

---

## Key Files Modified

### UserDAO.java
- Added explicit MySQL driver loading: `Class.forName("com.mysql.cj.jdbc.Driver");`
- Updated connection string with SSL and timezone parameters
- Improved error messages

### LoginServlet.java
- Authenticates user against database
- Creates session with user object
- Redirects to UserAccount.jsp on success

### UserAccount.jsp
- Displays logged-in user's information
- Verifies session exists
- Provides logout link

### login.jsp
- Login form with username/password fields
- Displays error messages if authentication fails

---

## Troubleshooting

### Error: "Invalid username or password" (even with correct credentials)

**Possible causes:**
1. Database user doesn't exist - run the SQL INSERT script above
2. Password mismatch - credentials are case-sensitive
3. Database connection failed silently - check db.properties
4. Column names don't match - verify table structure matches query

**Solution:**
- Verify data in database: `SELECT * FROM users;`
- Check MySQL is running on localhost:3306
- Verify credentials in db.properties

### Error: "No suitable driver found"

**Causes:**
1. Maven hasn't downloaded MySQL driver
2. WAR file doesn't contain mysql-connector-java JAR

**Solution:**
- Delete `target` folder
- Run Maven clean and package again
- Verify `WEB-INF/lib` contains `mysql-connector-java-8.0.33.jar`

### Error: "Cannot get a connection"

**Causes:**
1. MySQL server is not running
2. Connection string is incorrect
3. MySQL credentials are wrong

**Solution:**
- Start MySQL service
- Test connection: `mysql -h localhost -u root -p`
- Update db.properties with correct credentials

### Session not persisting

**Causes:**
1. Cookie settings in browser
2. Session timeout

**Solution:**
- Clear browser cookies
- Check browser allows cookies
- Verify session-timeout in web.xml

---

## Dependencies

The `pom.xml` includes:
- **javax.servlet-api 4.0.1** - Servlet API
- **mysql-connector-java 8.0.33** - MySQL JDBC Driver
- **junit 3.8.1** - Testing (optional)

All dependencies are automatically downloaded by Maven during build.

---

## Additional Notes

- This is a **learning/demo project** - passwords are stored in plaintext
- In production, use password hashing (bcrypt, scrypt, etc.)
- Use connection pooling (HikariCP, C3P0) for production
- Implement prepared statements (already done in this project)
- Add CSRF protection and input validation

---

**If you still have issues, verify:**
1. ✓ MySQL is running and accessible
2. ✓ Database `user_master` exists
3. ✓ Table `users` exists with correct schema
4. ✓ Demo user 'alice' exists in database
5. ✓ db.properties has correct MySQL credentials
6. ✓ Maven build completed successfully
7. ✓ WAR file contains mysql-connector JAR in WEB-INF/lib
8. ✓ Tomcat deployed the new WAR file
9. ✓ Tomcat is running

