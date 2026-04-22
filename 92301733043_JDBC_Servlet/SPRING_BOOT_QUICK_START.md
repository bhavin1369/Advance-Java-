# Spring Boot Library System - Quick Start Guide

## 5-Minute Setup

### Step 1: Database Setup (1 minute)

```bash
# Connect to MySQL
mysql -u root -p

# Create database
CREATE DATABASE studentdb;
USE studentdb;

# Create tables (simplified)
CREATE TABLE users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL
);

CREATE TABLE books (
    book_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity INT NOT NULL
);

# Create admin user (password: admin123)
INSERT INTO users (name, email, password, role) VALUES 
('Admin', 'admin@library.com', '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy2I5Zm', 'ADMIN');

# Add sample books
INSERT INTO books (title, author, category, quantity) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 5),
('Clean Code', 'Robert Martin', 'Technology', 3),
('1984', 'George Orwell', 'Dystopian', 4);
```

Or use the complete script:
```bash
mysql -u root -p < SPRING_BOOT_DATABASE_INIT.sql
```

### Step 2: Build Project (2 minutes)

```bash
# Navigate to project
cd C:\AJ\92301733043_JDBC_Servlet

# Build with Maven
mvn clean install
```

### Step 3: Run Application (1 minute)

```bash
# Option 1: Using Maven
mvn spring-boot:run

# Option 2: Using JAR (after build)
java -jar target/library-management-system.jar

# Application starts on http://localhost:8080
```

### Step 4: Access Application (1 minute)

```
Browser: http://localhost:8080
Email: admin@library.com
Password: admin123
```

**Done!** Your Spring Boot application is running! 🚀

---

## What You're Using

### Technology Stack
- **Framework:** Spring Boot 3.0.13
- **Web:** Spring MVC with Thymeleaf
- **Database:** Spring Data JPA + Hibernate
- **Security:** Spring Security with BCrypt
- **Server:** Embedded Tomcat
- **Build:** Maven

### Key Spring Boot Features

| Feature | Benefit |
|---------|---------|
| **Auto-Configuration** | Database auto-configured from properties |
| **Embedded Server** | No Tomcat installation needed |
| **Dependency Injection** | Spring manages all beans |
| **Spring Data JPA** | No DAO implementation code! |
| **Spring Security** | Enterprise-grade authentication |
| **Thymeleaf** | Modern template engine |

---

## Using the Application

### Viewing Books
```
1. Go to: http://localhost:8080/books
2. See all books in table format
3. Search by title, author, or category
```

### Adding Books
```
1. Click "Add New Book" button
2. Fill in: Title, Author, Category, Quantity
3. Click Submit
4. Book added automatically!
```

### Editing Books
```
1. Click "Edit" button on book row
2. Modify details
3. Click Update
4. Changes saved!
```

### Deleting Books
```
1. Click "Delete" button
2. Confirm deletion
3. Book removed!
```

---

## Understanding Spring Boot Structure

### Database Flow
```
Browser Form Input
    ↓
BookController receives request (@PostMapping)
    ↓
BookService processes business logic (@Service)
    ↓
BookRepository queries database (JpaRepository)
    ↓
Hibernate generates SQL automatically
    ↓
MySQL executes and returns data
    ↓
Response sent back to template
```

### Key Files Explained

```
LibraryManagementApplication.java
├─ Entry point (@SpringBootApplication)
├─ Starts embedded Tomcat
└─ Enables Spring auto-configuration

Book.java & User.java
├─ Entity classes (maps to database tables)
├─ Lombok reduces boilerplate (@Data, @NoArgsConstructor)
└─ Validation annotations (@NotBlank, @Email)

BookRepository & UserRepository
├─ Spring Data JPA interfaces (NO implementation code!)
├─ Spring generates database access layer
└─ Supports custom queries (@Query)

BookService & UserService
├─ Business logic layer
├─ Handles validation and transactions
└─ Called by controllers

BookController & HomeController
├─ Web request handlers (@Controller)
├─ Receives HTTP requests
├─ Calls services and returns views
└─ Maps URLs to methods

application.properties
├─ Centralized configuration
├─ Database credentials
├─ Server settings
└─ Logging levels

Thymeleaf Templates
├─ HTML files with Spring integration
├─ Much better than JSP
└─ Dynamic content with th: namespace
```

---

## Common Tasks

### Add a New Field to Books

**Step 1: Update Entity**
```java
// Book.java
@Column(name = "isbn")
private String isbn;

@Column(name = "price")
private BigDecimal price;
```

**Step 2: Update Database**
```sql
ALTER TABLE books ADD COLUMN isbn VARCHAR(20);
ALTER TABLE books ADD COLUMN price DECIMAL(10, 2);
```

**Step 3: Update Form**
```html
<!-- templates/books/add.html -->
<input type="text" name="isbn" required>
<input type="number" name="price" step="0.01" required>
```

**Done!** Spring Boot handles everything automatically!

### Add a New Search Filter

**Step 1: Add Repository Method**
```java
// BookRepository.java
List<Book> findByPriceGreaterThan(BigDecimal price);
```

**Step 2: Add Service Method**
```java
// BookService.java
public List<Book> getExpensiveBooks(BigDecimal price) {
    return bookRepository.findByPriceGreaterThan(price);
}
```

**Step 3: Add Controller Endpoint**
```java
// BookController.java
@GetMapping("/expensive")
public String getExpensiveBooks(@RequestParam BigDecimal price, Model model) {
    model.addAttribute("books", bookService.getExpensiveBooks(price));
    return "books/list";
}
```

**Step 4: Add Link in Template**
```html
<!-- templates/books/list.html -->
<a href="/books/expensive?price=10">Expensive Books</a>
```

**Done!** No SQL, no DAO, no transaction code!

---

## Troubleshooting

### Issue: Connection Refused

**Check MySQL:**
```bash
# Windows
net start MySQL80

# Linux/Mac
sudo systemctl start mysql
```

**Check credentials in application.properties:**
```properties
spring.datasource.username=root
spring.datasource.password=root
```

### Issue: Build Fails

**Clear cache and rebuild:**
```bash
mvn clean
mvn install
```

### Issue: Login Fails

**Reset password:**
```sql
UPDATE users SET password='$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy2I5Zm' 
WHERE email='admin@library.com';
-- Password is now: admin123
```

### Issue: Template Not Found

**Ensure file structure:**
```
src/main/resources/templates/
├── books/
│   ├── list.html (for return "books/list")
│   ├── add.html
│   └── edit.html
├── login.html
└── dashboard.html
```

---

## Spring Boot Magic Explained

### Spring Data JPA - No DAO Needed!

**Old Way (Traditional Hibernate):**
```java
// BookDAO.java - 150 lines of code
public List<Book> getAllBooks() {
    Session session = HibernateUtil.openSession();
    try {
        Query query = session.createQuery("FROM Book");
        return query.list();
    } finally {
        session.close();
    }
}
```

**New Way (Spring Boot):**
```java
// BookRepository.java - 1 interface!
@Repository
public interface BookRepository extends JpaRepository<Book, Long> {
    // Spring generates: findAll(), save(), delete(), update(), count(), etc.
    // Over 18 CRUD methods automatically!
}
```

### Spring Security - No Login Servlet Needed!

**Old Way:**
```java
// LoginServlet.java - 100+ lines
protected void doPost(HttpServletRequest request, ...) {
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    
    // Manual query and validation
    User user = userDAO.getUserByEmail(email);
    if (user != null && passwordMatches(user.getPassword(), password)) {
        request.getSession().setAttribute("user", user);
        // ...
    }
}
```

**New Way:**
```java
// Spring Security handles everything!
// Login is automatic - just decorate controller:
@GetMapping("/admin")
@PreAuthorize("hasRole('ADMIN')")
public String adminPanel() {
    return "admin";
}

// Login form automatically redirected
// Password hashing automatic (BCrypt)
// Session management automatic
// Logout automatic
```

### Dependency Injection - No Manual Creation!

**Old Way:**
```java
public class BookServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();
    private UserDAO userDAO = new UserDAO();
    // Hard-coded, tightly coupled
}
```

**New Way:**
```java
@Controller
public class BookController {
    @Autowired
    private BookService bookService;
    
    @Autowired
    private UserService userService;
    
    // Spring injects dependencies automatically
    // Easy to mock for testing
}
```

---

## Performance Tips

### Enable Caching
```properties
# application.properties
spring.jpa.properties.hibernate.cache.use_query_cache=true
spring.jpa.properties.hibernate.cache.region.factory_class=org.hibernate.cache.jcache.JCacheRegionFactory
```

### Enable Template Caching
```properties
# application.properties
spring.thymeleaf.cache=true
```

### Use Pagination
```java
@GetMapping
public String listBooks(
    @RequestParam(defaultValue = "0") int page,
    Model model) {
    model.addAttribute("books", bookService.getBooks(PageRequest.of(page, 10)));
    return "books/list";
}
```

---

## Testing

### Manual Testing Checklist
- [ ] Login with admin@library.com / admin123
- [ ] View all books
- [ ] Search for books
- [ ] Add new book
- [ ] Edit book details
- [ ] Delete book
- [ ] Logout and login again

### Automated Testing Example
```java
@SpringBootTest
class BookControllerTests {
    @Autowired
    private MockMvc mockMvc;
    
    @Test
    void testGetBooks() throws Exception {
        mockMvc.perform(get("/books"))
            .andExpect(status().isOk())
            .andExpect(model().attributeExists("books"));
    }
}
```

---

## Deployment

### Deploy to Production
```bash
# Build JAR
mvn clean package

# Run JAR
java -jar target/library-management-system.jar

# Access on port 8080
# http://your-server:8080
```

### Docker Deployment
```bash
# Build image
docker build -t library-system .

# Run container
docker run -p 8080:8080 library-system
```

### Cloud Deployment (AWS, Azure, GCP)
1. Build JAR with `mvn clean package`
2. Upload to cloud platform
3. Configure environment variables
4. Start application

---

## Documentation

For more detailed information, see:

| Document | Contains |
|----------|----------|
| **SPRING_BOOT_README.md** | Complete user guide |
| **SPRING_BOOT_MIGRATION_GUIDE.md** | Architecture details |
| **SPRING_BOOT_CONVERSION_COMPLETE.md** | Full technical summary |
| **SPRING_BOOT_DATABASE_INIT.sql** | Database setup script |

---

## Key Takeaways

### What Spring Boot Gives You
✅ **Automatic Configuration** - Smart defaults, minimal setup  
✅ **Embedded Server** - No server installation  
✅ **Dependency Injection** - Loose coupling, easy testing  
✅ **Transaction Management** - Automatic ACID guarantees  
✅ **Spring Ecosystem** - Data JPA, Security, Cloud, etc.  
✅ **Production Ready** - Monitoring, metrics, health checks  
✅ **Rapid Development** - Build features fast  

### What Makes Spring Boot Special
1. **Convention over Configuration** - Smart defaults
2. **Opinionated** - Best practices built-in
3. **Standalone** - No external servers needed
4. **Industry Standard** - Used by Netflix, Amazon, Google
5. **Amazing Community** - Tons of tutorials and help

---

## Next Steps

### Learn More
1. Read `SPRING_BOOT_MIGRATION_GUIDE.md`
2. Try adding new features
3. Write unit tests
4. Explore Spring Security in depth

### Build More
1. Create REST API endpoints
2. Add user registration
3. Implement book borrowing feature
4. Add notification system

### Go Advanced
1. Learn microservices
2. Explore cloud deployment
3. Master performance optimization
4. Study reactive programming

---

## Community & Support

### Official Resources
- **Spring.io** - https://spring.io
- **Baeldung** - https://www.baeldung.com
- **Stack Overflow** - Tag: spring-boot

### Learning Platforms
- **Udemy** - Spring Boot courses
- **Pluralsight** - Java Spring path
- **LinkedIn Learning** - Spring Boot essentials

### Community
- **GitHub Discussions** - Ask questions
- **Spring Community Forum** - Get help
- **Reddit** - r/learnprogramming

---

## Quick Reference

### Common Commands
```bash
# Build project
mvn clean install

# Run application
mvn spring-boot:run

# Build JAR
mvn clean package

# Run tests
mvn test

# View dependency tree
mvn dependency:tree
```

### Key Annotations
```java
@SpringBootApplication      // Main entry point
@Controller                 // Web controller
@Service                    // Business logic
@Repository                 // Data access
@Autowired                  // Dependency injection
@Transactional              // Transaction management
@GetMapping, @PostMapping   // Request mapping
@Valid                      // Bean validation
```

### Application Properties
```properties
server.port=8080
spring.datasource.url=
spring.datasource.username=
spring.jpa.hibernate.ddl-auto=update
spring.thymeleaf.cache=false
logging.level.root=WARN
```

---

## Congratulations!

You now have a **production-ready Spring Boot application**! 🎉

### What You Have
✅ Modern architecture  
✅ Enterprise-grade security  
✅ Scalable design  
✅ Clean code  
✅ Full documentation  
✅ Sample data  

### What's Next
📈 Add more features  
🚀 Deploy to cloud  
📱 Build mobile app  
🔌 Create REST API  
⚡ Optimize performance  

---

**Happy coding with Spring Boot!** 💻🚀

---

**Quick Links:**
- [Spring Boot Documentation](https://docs.spring.io/spring-boot/)
- [Spring Data JPA](https://spring.io/projects/spring-data-jpa)
- [Spring Security](https://spring.io/projects/spring-security)
- [Thymeleaf](https://www.thymeleaf.org/)

**Made with ❤️ for Java developers everywhere**
