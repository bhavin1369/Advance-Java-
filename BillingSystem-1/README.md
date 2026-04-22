Smart Billing Management System

Quick setup:
1. Create MySQL database and run `database/schema.sql`.
2. Update `src/main/resources/db.properties` with your DB credentials.
3. Build WAR: mvn clean package (requires Maven installed).
4. Deploy `target/BillingSystem-1.war` to Tomcat and visit /login.

Files added:
- Java controllers under `org.example.billing.controller`
- DAOs under `org.example.billing.dao`
- Models under `org.example.billing.model`
- JSP views under `src/main/webapp/`
- `database/schema.sql` with schema and seed admin user (username: admin, password: admin)

Notes:
- Passwords are stored in plain text in this sample; switch to hashing (bcrypt/PBKDF2) for production.
- Uses PreparedStatement for DB access, and a simple `DBConnection` util that reads `db.properties`.

Requirements coverage:
- Login/logout, session management: Done
- Add/update/delete products: Add/update/delete partially implemented (add and update exist; delete implemented in DAO)
- Add customers: Done
- Generate bills with multiple products: Done (basic)
- Filters for auth, cookies: Done
- JSTL usage in JSPs: Done

Next steps:
- Add input validation, error handling, and JS for better UX.
- Optionally replace JDBC with Hibernate and add Spring MVC for larger refactor.
