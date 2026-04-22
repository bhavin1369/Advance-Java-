JSP Login/Logout Demo (Session + Cookies)

What this app demonstrates
- Login using a servlet (`LoginServlet`) that authenticates a hard-coded user (admin/admin123).
- On successful login: creates an HTTP session attribute `username` and a cookie named `user`, then uses resp.sendRedirect(...) to move the browser to `secure.jsp`.
- On failed login: uses RequestDispatcher.forward(...) to forward back to `login.jsp` while keeping the URL `/login` (shows an error message).
- Logout via `LogoutServlet`: invalidates the session, clears the cookie, and redirects to `login.jsp`.

Files added/updated
- src/main/java/com/example/auth/LoginServlet.java  (handles login POST)
- src/main/java/com/example/auth/LogoutServlet.java (handles logout)
- src/main/webapp/login.jsp  (login form, shows error)
- src/main/webapp/secure.jsp (protected page; checks session)
- src/main/webapp/WEB-INF/web.xml (servlet mappings)
- pom.xml (has servlet-api dependency scope=provided)

Build & Deploy (Tomcat 9.0.115)
1. Build WAR (requires Maven):
   mvn -DskipTests package
   This produces target/92301733043_task_6_aj.war

2. Deploy to Tomcat 9 (example for Windows PowerShell):
   Copy the WAR to Tomcat's webapps folder, then start Tomcat (or restart if already running):

   $tomcat = 'C:\path\to\apache-tomcat-9.0.115'
   Copy-Item .\target\92301733043_task_6_aj.war "$tomcat\webapps\"
   Start-Process -FilePath "$tomcat\bin\startup.bat"

   Then open http://localhost:8080/92301733043_task_6_aj/

If you prefer to run from IDE, import as a Maven webapp and run/deploy to your Tomcat 9 server.

Quick test cases
- Successful login:
  Username: admin
  Password: admin123
  Expected: Browser redirected to /secure.jsp, shows welcome message; cookie `user` is set.

- Failed login:
  Enter wrong password. Expected: Page forwards back to login (URL stays /login), and you see the "Invalid username or password" message.

- Logout:
  Click logout link on secure.jsp. Expected: session invalidated, cookie cleared, browser redirected to login.jsp.

Notes and potential IDE issues
- The project uses the "javax.servlet-api" with scope "provided". If your IDE flags missing imports for javax.servlet.* while opening files, refresh Maven dependencies (e.g., "Maven -> Update Project" in Eclipse/STS or reimport in IntelliJ) so the provided dependency is available for compilation in the IDE.
- For Tomcat 9 use the javax.servlet API (as used). If you move to Tomcat 10+, you must migrate to jakarta.servlet artifacts and package names.

Security
- This is a demo with hard-coded credentials and no HTTPS — don't use in production. Replace with real authentication and secure cookies (HttpOnly, Secure) and CSRF protection for forms.

Questions or help
- If you want, I can switch the authentication to a simple in-memory user store, add a filter to protect all /secure/* pages, or implement "Remember me" via a long-lived cookie. Let me know which next step you'd like.
