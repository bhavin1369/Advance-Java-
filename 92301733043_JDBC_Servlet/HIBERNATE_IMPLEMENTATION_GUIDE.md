# Hibernate ORM Implementation Guide
## Library Management System

---

## Overview

This guide documents the complete migration of the Library Management System from JDBC to Hibernate ORM.

### What We Implemented:

1. **Annotated Entity Classes** (JPA/Hibernate)
   - Book.java
   - User.java
   - Issue.java

2. **Hibernate Configuration**
   - hibernate.cfg.xml for MySQL connectivity

3. **DAO Classes** (Data Access Objects)
   - HibernateUtil.java
   - BookDAO.java
   - UserDAO.java
   - IssueDAO.java

4. **Updated Servlets**
   - LoginServlet (using UserDAO)
   - BookServlet (using BookDAO)
   - UserServlet (using UserDAO)

5. **Documentation**
   - This implementation guide
   - Comprehensive JDBC vs Hibernate comparison

---

## Project Structure

```
src/main/java/com/library/
├── Entities/
│   ├── Book.java           (Entity - JPA Annotations)
│   ├── User.java           (Entity - JPA Annotations)
│   └── Issue.java          (Entity - JPA Annotations)
├── DAO/
│   ├── HibernateUtil.java  (SessionFactory management)
│   ├── BookDAO.java        (CRUD operations for Book)
│   ├── UserDAO.java        (CRUD operations for User)
│   └── IssueDAO.java       (CRUD operations for Issue)
├── Servlets/
│   ├── LoginServlet.java   (Updated - uses UserDAO)
│   ├── BookServlet.java    (Updated - uses BookDAO)
│   ├── UserServlet.java    (Updated - uses UserDAO)
│   ├── IssueServlet.java
│   └── ...
└── Beans/ (for JSP backward compatibility)
    ├── BookBean.java
    └── UserBean.java

src/main/resources/
└── hibernate.cfg.xml       (Hibernate configuration)

pom.xml                       (Maven dependencies)
```

---

## 1. ENTITY CLASSES (JPA Annotations)

### Book Entity

```java
@Entity
@Table(name = "books")
public class Book {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "book_id")
    private int bookId;
    
    @Column(name = "title", nullable = false, length = 100)
    private String title;
    
    @Column(name = "author", nullable = false, length = 100)
    private String author;
    
    @Column(name = "category", nullable = false, length = 50)
    private String category;
    
    @Column(name = "quantity", nullable = false)
    private int quantity;
    
    @OneToMany(mappedBy = "book", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Set<Issue> issues = new HashSet<>();
}
```

**Key Annotations:**
- `@Entity`: Marks class as JPA entity
- `@Table`: Maps to database table
- `@Id`: Primary key
- `@GeneratedValue(IDENTITY)`: Auto-increment
- `@Column`: Maps to database column with constraints
- `@OneToMany`: Relationship definition (Books have many Issues)

### User Entity

```java
@Entity
@Table(name = "users")
public class User {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_id")
    private int userId;
    
    @Column(name = "name", nullable = false, length = 100)
    private String name;
    
    @Column(name = "email", nullable = false, length = 100, unique = true)
    private String email;
    
    @Column(name = "password", nullable = false, length = 100)
    private String password;
    
    @Column(name = "role", nullable = false, length = 20)
    private String role;
    
    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Set<Issue> issues = new HashSet<>();
}
```

### Issue Entity

```java
@Entity
@Table(name = "issue")
public class Issue {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "issue_id")
    private int issueId;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "book_id", nullable = false)
    private Book book;
    
    @Column(name = "issue_date", nullable = false)
    private LocalDate issueDate;
    
    @Column(name = "return_date")
    private LocalDate returnDate;
    
    @Column(name = "fine")
    private int fine = 0;
}
```

**Relationship Annotations:**
- `@OneToMany`: One entity to many related entities
- `@ManyToOne`: Many entities to one related entity
- `@JoinColumn`: Foreign key reference
- `fetch = FetchType.LAZY`: Load related objects only when accessed
- `fetch = FetchType.EAGER`: Load immediately with parent
- `cascade = CascadeType.ALL`: Cascading operations (delete, update)

---

## 2. HIBERNATE CONFIGURATION

### hibernate.cfg.xml

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE hibernate-configuration PUBLIC 
    "-//Hibernate/Hibernate Configuration DTD 3.0//EN"
    "http://www.hibernate.org/dtd/hibernate-configuration-3.0.dtd">
<hibernate-configuration>
    <session-factory>
        
        <!-- Database Dialect -->
        <property name="dialect">org.hibernate.dialect.MySQL8Dialect</property>
        
        <!-- JDBC Connection Settings -->
        <property name="connection.driver_class">com.mysql.cj.jdbc.Driver</property>
        <property name="connection.url">
            jdbc:mysql://localhost:3306/studentdb?useSSL=false&serverTimezone=UTC
        </property>
        <property name="connection.username">root</property>
        <property name="connection.password"></property>
        
        <!-- Connection Pool -->
        <property name="connection.pool_size">20</property>
        
        <!-- Current Session Context -->
        <property name="current_session_context_class">thread</property>
        
        <!-- SQL Generation -->
        <property name="show_sql">false</property>
        <property name="format_sql">true</property>
        <property name="use_sql_comments">true</property>
        
        <!-- Database Schema Management -->
        <property name="hbm2ddl.auto">update</property>
        
        <!-- Caching (Optional) -->
        <!-- <property name="hibernate.cache.use_second_level_cache">true</property> -->
        
        <!-- Entity Mappings -->
        <mapping class="com.library.Book"/>
        <mapping class="com.library.User"/>
        <mapping class="com.library.Issue"/>
    </session-factory>
</hibernate-configuration>
```

**Configuration Properties:**

| Property | Value | Purpose |
|----------|-------|---------|
| dialect | MySQL8Dialect | Database dialect |
| connection.url | jdbc:mysql://... | Database connection |
| connection.pool_size | 20 | Connection pool size |
| show_sql | false | Log SQL statements |
| format_sql | true | Format logged SQL |
| hbm2ddl.auto | update | Schema management |

---

## 3. HIBERNATEUTIL CLASS

```java
public class HibernateUtil {
    private static SessionFactory sessionFactory;
    
    static {
        try {
            Configuration configuration = new Configuration();
            configuration.configure("hibernate.cfg.xml");
            
            ServiceRegistry serviceRegistry = new StandardServiceRegistryBuilder()
                .applySettings(configuration.getProperties())
                .build();
            
            sessionFactory = configuration.buildSessionFactory(serviceRegistry);
            System.out.println("[HibernateUtil] SessionFactory initialized!");
            
        } catch (Throwable ex) {
            System.err.println("[HibernateUtil] Error initializing Hibernate!");
            ex.printStackTrace();
            throw new ExceptionInInitializerError(ex);
        }
    }
    
    public static Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }
    
    public static Session openSession() {
        return sessionFactory.openSession();
    }
    
    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }
    
    public static void shutdown() {
        if (sessionFactory != null) {
            sessionFactory.close();
        }
    }
}
```

**Key Concepts:**

1. **Singleton Pattern**: SessionFactory is created once and reused
2. **Static Initialization**: Configuration loaded when class is first used
3. **Thread-Safe**: SessionFactory is thread-safe
4. **Resource Management**: Proper cleanup in shutdown method

---

## 4. DATA ACCESS OBJECTS (DAOs)

### BookDAO - Complete CRUD Example

```java
public class BookDAO {
    
    // CREATE
    public static boolean addBook(Book book) {
        Session session = null;
        Transaction transaction = null;
        
        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            
            session.save(book);  // Hibernate generates INSERT SQL
            transaction.commit();
            
            System.out.println("[BookDAO] Book added: " + book.getTitle());
            return true;
            
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[BookDAO] Error adding book: " + e.getMessage());
            return false;
            
        } finally {
            if (session != null) session.close();
        }
    }
    
    // READ All
    public static List<Book> getAllBooks() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            
            // HQL - Object-oriented query language
            String hql = "FROM Book ORDER BY bookId DESC";
            Query<Book> query = session.createQuery(hql, Book.class);
            
            return query.getResultList();
            
        } catch (Exception e) {
            System.err.println("[BookDAO] Error retrieving books: " + e.getMessage());
            return List.of();
            
        } finally {
            if (session != null) session.close();
        }
    }
    
    // READ Single
    public static Book getBookById(int bookId) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            return session.get(Book.class, bookId);  // Direct fetch by ID
            
        } catch (Exception e) {
            System.err.println("[BookDAO] Error retrieving book: " + e.getMessage());
            return null;
            
        } finally {
            if (session != null) session.close();
        }
    }
    
    // SEARCH
    public static List<Book> searchBooksByTitle(String title) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            
            // Parameterized query (prevents SQL injection)
            String hql = "FROM Book WHERE LOWER(title) LIKE LOWER(CONCAT('%', :title, '%'))";
            Query<Book> query = session.createQuery(hql, Book.class);
            query.setParameter("title", title);  // Automatic escaping
            
            return query.getResultList();
            
        } catch (Exception e) {
            System.err.println("[BookDAO] Error searching books: " + e.getMessage());
            return List.of();
            
        } finally {
            if (session != null) session.close();
        }
    }
    
    // UPDATE
    public static boolean updateBook(Book book) {
        Session session = null;
        Transaction transaction = null;
        
        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            
            session.update(book);  // Hibernate generates UPDATE SQL
            transaction.commit();
            
            System.out.println("[BookDAO] Book updated: " + book.getTitle());
            return true;
            
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[BookDAO] Error updating book: " + e.getMessage());
            return false;
            
        } finally {
            if (session != null) session.close();
        }
    }
    
    // DELETE
    public static boolean deleteBook(int bookId) {
        Session session = null;
        Transaction transaction = null;
        
        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            
            Book book = session.get(Book.class, bookId);
            if (book != null) {
                session.delete(book);  // Hibernate generates DELETE SQL
                transaction.commit();
                return true;
            }
            
            transaction.rollback();
            return false;
            
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[BookDAO] Error deleting book: " + e.getMessage());
            return false;
            
        } finally {
            if (session != null) session.close();
        }
    }
}
```

---

## 5. UPDATED SERVLETS

### LoginServlet - Before and After

**BEFORE (JDBC):**
```java
Connection con = DBConnection.getConnection();
String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
PreparedStatement ps = con.prepareStatement(sql);
ps.setString(1, email);
ps.setString(2, password);
ResultSet rs = ps.executeQuery();

if (rs.next()) {
    UserBean user = new UserBean();
    user.setUserId(rs.getInt("user_id"));
    user.setName(rs.getString("name"));
    // ... manual mapping continues
}
```

**AFTER (Hibernate):**
```java
User user = UserDAO.authenticate(email, password);

if (user != null) {
    UserBean userBean = new UserBean();
    userBean.setUserId(user.getUserId());
    userBean.setName(user.getName());
    // ... Maps entity to bean for JSP
}
```

**Benefits:**
- Single method call instead of manual SQL
- Automatic result mapping
- Better error handling
- Cleaner code

---

## 6. MAVEN DEPENDENCIES

### pom.xml Additions

```xml
<!-- Hibernate Core -->
<dependency>
    <groupId>org.hibernate</groupId>
    <artifactId>hibernate-core</artifactId>
    <version>5.6.15.Final</version>
</dependency>

<!-- JPA API -->
<dependency>
    <groupId>javax.persistence</groupId>
    <artifactId>javax.persistence-api</artifactId>
    <version>2.2</version>
</dependency>

<!-- Logging -->
<dependency>
    <groupId>org.slf4j</groupId>
    <artifactId>slf4j-api</artifactId>
    <version>1.7.36</version>
</dependency>
```

---

## 7. USAGE EXAMPLES

### Adding a Book

```java
// Create book entity
Book book = new Book("The Great Gatsby", "F. Scott Fitzgerald", "Fiction", 5);

// Save to database
if (BookDAO.addBook(book)) {
    System.out.println("Book saved successfully!");
}
```

### Searching Books

```java
// Search by title
List<Book> results = BookDAO.searchBooksByTitle("Gatsby");

// Display results
for (Book book : results) {
    System.out.println(book.getTitle() + " by " + book.getAuthor());
}
```

### Authentication

```java
// Authenticate user
User user = UserDAO.authenticate("admin@library.com", "admin123");

if (user != null) {
    System.out.println("User authenticated: " + user.getName());
} else {
    System.out.println("Authentication failed!");
}
```

### Issuing a Book

```java
// Create issue
User user = UserDAO.getUserById(1);
Book book = BookDAO.getBookById(1);

Issue issue = new Issue(user, book, LocalDate.now());

// Save issue
if (IssueDAO.issueBook(issue)) {
    System.out.println("Book issued successfully!");
}
```

---

## 8. HQL (Hibernate Query Language) EXAMPLES

### Basic Queries

```java
// Get all books
"FROM Book"

// Get with ordering
"FROM Book ORDER BY title ASC"

// Get with filtering
"FROM Book WHERE category = 'Fiction'"

// Parameterized query (prevents SQL injection)
"FROM Book WHERE title LIKE :keyword"
Query<Book> q = session.createQuery(hql, Book.class);
q.setParameter("keyword", "%" + keyword + "%");
```

### Advanced Queries

```java
// Join with relationships
"FROM Issue i JOIN i.user u JOIN i.book b WHERE u.userId = :userId"

// Aggregation
"SELECT COUNT(*) FROM Book WHERE quantity > 0"

// Projection (select specific columns)
"SELECT b.title, b.author FROM Book b WHERE b.category = :category"

// Named parameters
"FROM Book WHERE author = :author AND category = :category"
```

---

## 9. TRANSACTION MANAGEMENT

### Basic Transaction Pattern

```java
Session session = null;
Transaction transaction = null;

try {
    session = HibernateUtil.openSession();
    transaction = session.beginTransaction();
    
    // Perform database operations
    session.save(entity);
    session.update(entity);
    
    transaction.commit();  // All changes committed
    
} catch (Exception e) {
    if (transaction != null) {
        transaction.rollback();  // Rollback on error
    }
    e.printStackTrace();
    
} finally {
    if (session != null) {
        session.close();  // Always close session
    }
}
```

**Guarantees:**
- All-or-nothing: Either all operations succeed or all rollback
- Consistency: Database remains in valid state
- Automatic rollback on exception

---

## 10. DEPLOYMENT & EXECUTION

### Build with Maven

```bash
mvn clean package
```

### Deploy to Tomcat

```bash
cp target/92301733043_JDBC_Servlet.war $CATALINA_HOME/webapps/
```

### Database Setup

```sql
-- Run DATABASE_INIT.sql to create tables
-- Hibernate will automatically create tables if hbm2ddl.auto=update
```

### Testing

1. Start Tomcat server
2. Navigate to http://localhost:8080/92301733043_JDBC_Servlet/
3. Login with credentials:
   - Email: admin@library.com
   - Password: admin123
4. Test book management features

---

## 11. MIGRATION CHECKLIST

- [x] Add Hibernate dependencies to pom.xml
- [x] Create annotated entity classes (Book, User, Issue)
- [x] Create hibernate.cfg.xml configuration file
- [x] Create HibernateUtil utility class
- [x] Create DAO classes (BookDAO, UserDAO, IssueDAO)
- [x] Update Servlets to use DAO classes
- [x] Maintain backward compatibility with JSP pages
- [x] Remove direct JDBC imports from Servlets
- [x] Test all functionality

---

## 12. TROUBLESHOOTING

### Problem: "SessionFactory not initialized"
**Solution:** Ensure hibernate.cfg.xml is in `src/main/resources/` folder

### Problem: "Table not found" error
**Solution:** Set `hbm2ddl.auto` to `create` or `update` in configuration

### Problem: "Lazy loading exception"
**Solution:** Use `JOIN FETCH` in HQL or change to `FetchType.EAGER`

### Problem: "Duplicate key exception"
**Solution:** Check unique constraints in entity @Column annotations

---

## 13. PERFORMANCE TIPS

1. **Use Appropriate Fetch Strategies**
   ```java
   @OneToMany(fetch = FetchType.LAZY)  // Load only when needed
   ```

2. **Enable SQL Logging for Development**
   ```xml
   <property name="show_sql">true</property>
   ```

3. **Use Connection Pooling**
   ```xml
   <property name="connection.pool_size">20</property>
   ```

4. **Avoid N+1 Query Problem**
   ```java
   // Use JOIN FETCH
   "FROM Issue i JOIN FETCH i.user JOIN FETCH i.book"
   ```

5. **Consider Caching for Read-Heavy Operations**
   ```xml
   <property name="hibernate.cache.use_second_level_cache">true</property>
   ```

---

## 14. NEXT STEPS

### Phase 2: Spring Integration
- Add Spring Framework
- Implement @Transactional
- Use Spring Data JPA

### Phase 3: Advanced Features
- Second-level caching (Redis)
- Query performance monitoring
- Audit logging (Envers)

### Phase 4: REST API
- Create REST endpoints
- Use Spring Boot
- API documentation (Swagger)

---

## References

- **Hibernate Documentation**: https://hibernate.org/orm/documentation/
- **JPA Specification**: https://projects.eclipse.org/projects/ee4j.jpa
- **MySQL Connector**: https://dev.mysql.com/doc/connector-j/8.0/en/
- **Maven Central Repository**: https://mvnrepository.com/

---

## Summary

This implementation demonstrates:
- ✓ Complete JDBC to Hibernate migration
- ✓ Proper entity design with JPA annotations
- ✓ Centralized DAO layer using Hibernate
- ✓ Clean separation of concerns
- ✓ Maintainable and scalable architecture
- ✓ Foundation for future enterprise features

The Library Management System is now ready for growth and can easily integrate with Spring Framework or other enterprise technologies!
