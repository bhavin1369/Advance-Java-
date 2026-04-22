# Quick Start Guide - Library Management System Enhanced Edition

## 🎯 What's New?

This enhanced version includes:
- **JavaBeans** for clean data transfer
- **JSTL Tags** for dynamic JSP pages
- **Authentication Filter** for security
- **Professional UI** that's simple and easy to understand
- **Login System** with session management
- **Search Functionality** for books and users

---

## ⚡ Quick Setup (5 minutes)

### Step 1: Database Setup
```sql
-- Run these in MySQL:

CREATE DATABASE studentdb;

-- Create users table
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(100) NOT NULL,
  role VARCHAR(20) NOT NULL
);

-- Create books table
CREATE TABLE books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  author VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  quantity INT NOT NULL
);

-- Create issue table
CREATE TABLE issue (
  issue_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  book_id INT NOT NULL,
  issue_date DATE NOT NULL,
  return_date DATE,
  fine INT DEFAULT 0,
  FOREIGN KEY(user_id) REFERENCES users(user_id),
  FOREIGN KEY(book_id) REFERENCES books(book_id)
);

-- Add demo admin user
INSERT INTO users (name, email, password, role) 
VALUES ('Admin User', 'admin@library.com', 'admin123', 'admin');

-- Add demo books
INSERT INTO books (title, author, category, quantity) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 5),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 3),
('1984', 'George Orwell', 'Fiction', 2),
('Sapiens', 'Yuval Harari', 'Non-Fiction', 4),
('Dune', 'Frank Herbert', 'Science', 6);
```

### Step 2: Deploy Application
1. Build: `mvn clean package`
2. Copy WAR to Tomcat `webapps` folder
3. Start Tomcat
4. Access: `http://localhost:8080/92301733043_JDBC_Servlet/`

### Step 3: Login
- **URL**: `http://localhost:8080/92301733043_JDBC_Servlet/login.jsp`
- **Email**: `admin@library.com`
- **Password**: `admin123`

---

## 🎓 Understanding New Features

### JavaBeans

**What are they?**
Java classes that follow certain conventions for storing data.

**Example: BookBean**
```java
public class BookBean {
    private int bookId;
    private String title;
    
    // No-arg constructor
    public BookBean() {}
    
    // Getters
    public int getBookId() { return bookId; }
    public String getTitle() { return title; }
    
    // Setters
    public void setBookId(int id) { this.bookId = id; }
    public void setTitle(String t) { this.title = t; }
}
```

**Usage in Servlet:**
```java
BookBean book = new BookBean();
book.setTitle("The Great Gatsby");
request.setAttribute("book", book);
```

**Usage in JSP:**
```jsp
<c:out value="${book.title}" />  <!-- The Great Gatsby -->
```

---

### JSTL Tags

**What are they?**
Template tags that make JSP pages cleaner and more powerful.

#### 1. Loop Through Items (`<c:forEach>`)
```jsp
<!-- Before: Messy Java code -->
<%
  for(BookBean book : books) {
    out.println(book.getTitle());
  }
%>

<!-- After: Clean JSTL -->
<c:forEach var="book" items="${books}">
  <c:out value="${book.title}" />
</c:forEach>
```

#### 2. Display Values (`<c:out>`)
```jsp
<!-- Safe output (prevents XSS attacks) -->
<c:out value="${book.title}" />

<!-- Alternative: ${book.title} (not as safe) -->
```

#### 3. Conditional Logic (`<c:choose>`)
```jsp
<c:choose>
  <c:when test="${book.quantity > 5}">
    <span>✓ Available</span>
  </c:when>
  <c:when test="${book.quantity > 0}">
    <span>⚠ Low Stock</span>
  </c:when>
  <c:otherwise>
    <span>✗ Out of Stock</span>
  </c:otherwise>
</c:choose>
```

#### 4. Declare Variables (`<c:set>`)
```jsp
<c:set var="totalBooks" value="${books.size()}" />
Total: <c:out value="${totalBooks}" />
```

#### 5. Check Empty (`<c:if>`)
```jsp
<c:if test="${empty books}">
  <p>No books found</p>
</c:if>
```

---

### Authentication Filter

**What is it?**
A Java class that intercepts requests to protected pages and checks if user is logged in.

**How it works:**
```
User tries to access /viewBooks.jsp
        ↓
AuthenticationFilter intercepts request
        ↓
Check: Is session valid? Is user logged in?
        ↓
YES → Allow access
NO → Redirect to /login.jsp
```

**Protected Pages:**
- `/viewBooks.jsp` - View all books
- `/addBook.jsp` - Add new book
- `/users.jsp` - Manage users
- `/dashboard.jsp` - Transaction history

**Implementation:**
```java
@WebFilter(urlPatterns = {"/viewBooks.jsp", "/addBook.jsp"})
public class AuthenticationFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) {
        HttpSession session = request.getSession(false);
        
        if (session != null && session.getAttribute("loggedInUser") != null) {
            // User is logged in, continue
            chain.doFilter(req, res);
        } else {
            // User not logged in, redirect to login
            response.sendRedirect("/login.jsp");
        }
    }
}
```

---

### Session Management

**What is a session?**
A way to store user information across multiple page requests.

**Login Process:**
```java
// 1. User logs in
// 2. Credentials validated
// 3. Create session
HttpSession session = request.getSession(true);
session.setAttribute("loggedInUser", userBean);
session.setMaxInactiveInterval(30 * 60); // 30 minutes

// 4. Redirect to dashboard
response.sendRedirect("/dashboard.jsp");
```

**Access Session in JSP:**
```jsp
<!-- Get user from session -->
<c:out value="${sessionScope.loggedInUser.name}" />
```

**Logout:**
```java
HttpSession session = request.getSession(false);
if (session != null) {
    session.invalidate(); // Clear session
}
response.sendRedirect("/login.jsp");
```

---

## 📱 New Pages

### login.jsp
**Purpose**: User authentication
**Features**:
- Clean login form
- Email & password fields
- Error messages
- Demo credentials shown

**Flow**:
1. User enters email & password
2. Click "Log In"
3. LoginServlet validates
4. If valid → Create session → Go to dashboard
5. If invalid → Show error → Back to login

### viewBooks.jsp
**Purpose**: Display all books
**Features**:
- Table of all books
- Search functionality
- Status badges (Available/Low/Out)
- Add book button
- Uses JSTL `<c:forEach>`

**JSTL Example**:
```jsp
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:forEach var="book" items="${books}">
  <tr>
    <td><c:out value="${book.title}" /></td>
    <td><c:out value="${book.author}" /></td>
    <c:choose>
      <c:when test="${book.quantity > 0}">
        <td>✓ Available</td>
      </c:when>
      <c:otherwise>
        <td>✗ Out of Stock</td>
      </c:otherwise>
    </c:choose>
  </tr>
</c:forEach>
```

### addBook.jsp
**Purpose**: Add new book
**Features**:
- Simple form
- Category dropdown
- Validation
- Help text

**Form Fields**:
1. **Title** (required) - Book name
2. **Author** (required) - Author name
3. **Category** (required) - Choose from list
4. **Quantity** (required) - Number of copies

### dashboard.jsp
**Purpose**: Issue/Return books, view transactions
**Features**:
- Issue book form
- Return book form
- Transaction history

### users.jsp
**Purpose**: Manage users
**Features**:
- Add new user
- Search users
- View all users

---

## 🔍 Search Functionality

### How It Works

**In viewBooks.jsp:**
```jsx
// Client-side search (instant filtering)
document.getElementById('searchInput').addEventListener('keyup', function(e) {
    const searchTerm = e.target.value.toLowerCase();
    const rows = document.querySelectorAll('tbody tr');
    
    rows.forEach(row => {
        const text = row.textContent.toLowerCase();
        row.style.display = text.includes(searchTerm) ? '' : 'none';
    });
});
```

**In users.jsp:**
```jsp
<!-- Server-side search (database query) -->
<c:set var="searchQuery" value="${param.search}" />

<!-- Query with LIKE if search parameter exists -->
<% if (searchQuery != null) { 
    sql += " WHERE name LIKE ? OR email LIKE ?";
} %>
```

---

## 🛡️ Security Features

### 1. XSS Prevention (Cross-Site Scripting)
```jsp
<!-- SAFE: JSTL escapes HTML -->
<c:out value="${userInput}" />

<!-- NOT SAFE: Raw output -->
${userInput}  <!-- Could execute malicious code -->
```

### 2. SQL Injection Prevention
```java
// SAFE: PreparedStatement
String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
PreparedStatement ps = con.prepareStatement(sql);
ps.setString(1, email);
ps.setString(2, password);

// NOT SAFE: String concatenation
String sql = "SELECT * FROM users WHERE email = '" + email + "'";
```

### 3. Authentication
```java
// Only logged-in users can access protected pages
if (session.getAttribute("loggedInUser") == null) {
    response.sendRedirect("/login.jsp");
}
```

---

## 📝 Code Examples

### Example 1: Add User in Database
```java
@WebServlet("/addUser")
public class UserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            Connection con = DBConnection.getConnection();
            
            String sql = "INSERT INTO users(name, email, password, role) VALUES(?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            
            ps.setString(1, req.getParameter("name"));
            ps.setString(2, req.getParameter("email"));
            ps.setString(3, req.getParameter("password"));
            ps.setString(4, req.getParameter("role"));
            
            ps.executeUpdate();
            res.sendRedirect("users.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

### Example 2: Display Books with JSTL
```jsp
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Get books from servlet -->
<c:set var="books" value="${requestScope.books}" />

<!-- Check if books exist -->
<c:choose>
  <c:when test="${empty books}">
    <p>No books found</p>
  </c:when>
  <c:otherwise>
    <table>
      <c:forEach var="book" items="${books}">
        <tr>
          <td><c:out value="${book.title}" /></td>
          <td><c:out value="${book.author}" /></td>
          <td><c:out value="${book.quantity}" /></td>
        </tr>
      </c:forEach>
    </table>
  </c:otherwise>
</c:choose>
```

### Example 3: Store User in Session
```java
// In LoginServlet
UserBean user = new UserBean();
user.setUserId(rs.getInt("user_id"));
user.setName(rs.getString("name"));
user.setRole(rs.getString("role"));

// Store in session
HttpSession session = request.getSession(true);
session.setAttribute("loggedInUser", user);

// Access in JSP
<c:out value="${sessionScope.loggedInUser.name}" />
```

---

## ⚠️ Common Issues & Solutions

### Issue 1: Login Not Working
**Problem**: "Invalid email or password"
**Solution**:
- Check credentials match exactly
- Use: `admin@library.com` / `admin123`
- Check database has users table

### Issue 2: "Please Login First" Message
**Problem**: Redirects to login even when logged in
**Solution**:
- Session expired
- Browser cookies cleared
- Try logging in again
- Check server logs

### Issue 3: Search Not Working
**Problem**: Search box doesn't filter results
**Solution**:
- Enable JavaScript in browser
- Check browser console for errors
- Try server-side search instead

### Issue 4: Add Book Returns Error
**Problem**: Can't add book to database
**Solution**:
- Check all form fields filled
- Check database connection
- Check books table exists
- Check user has admin role

### Issue 5: Pages Look Different
**Problem**: Styling not applied
**Solution**:
- Clear browser cache (Ctrl+Shift+Delete)
- Hard refresh (Ctrl+F5)
- Check styles.css is deployed

---

## 📊 System Requirements

| Component | Requirement |
|-----------|-------------|
| Java | 11 or higher |
| MySQL | 5.7 or higher |
| Tomcat | 9.0 or higher |
| Browser | Modern (Chrome, Firefox, Edge, Safari) |

---

## 🎓 Learning Resources

### JSTL Documentation
- **Core Tags**: `<c:if>`, `<c:forEach>`, `<c:choose>`
- **Output Tags**: `<c:out>` for safe display
- **URL**: https://tomcat.apache.org/tomcat-9.0-doc/jstl.html

### JavaBeans Conventions
- **Serializable**: `implements Serializable` (optional)
- **No-arg Constructor**: `public ClassName() {}`
- **Properties**: `private` with public getters/setters

### Servlet Filters
- **Interface**: `javax.servlet.Filter`
- **Methods**: `init()`, `doFilter()`, `destroy()`
- **Annotation**: `@WebFilter`

---

## ✅ Testing Checklist

- [ ] Database created and populated
- [ ] Application deployed successfully
- [ ] Can access login page
- [ ] Can login with admin credentials
- [ ] Can view books page with JSTL table
- [ ] Search functionality works
- [ ] Can add new book
- [ ] Can access users page
- [ ] Can add new user
- [ ] Can issue book
- [ ] Can return book
- [ ] Can logout
- [ ] After logout, can't access protected pages

---

## 🚀 Next Steps

1. **Customize Database**
   - Add your own books
   - Create users
   - Test all features

2. **Deploy to Production**
   - Set up MySQL on server
   - Configure DB connection
   - Build WAR file
   - Deploy to Tomcat

3. **Enhance Features**
   - Add delete functionality
   - Add edit book details
   - Add book reviews
   - Add email notifications

4. **Security Hardening**
   - Use HTTPS
   - Hash passwords (bcrypt)
   - Add CSRF tokens
   - Rate limiting

---

## 📞 Support

**Stuck?** Check these resources:
1. Look at ENHANCED_README.md
2. Check ENHANCEMENT_DOCUMENTATION.md
3. Review example code in JSP files
4. Check Tomcat logs for errors

---

**Happy Learning! 🎉**

This system is designed to be simple, easy to understand, and production-ready.

**Version**: 1.0 Enhanced
**Last Updated**: April 19, 2026
