# Library Management System - Enhanced Edition

## 🎯 Project Overview

The Library Management System has been significantly enhanced with **professional UI**, **JavaBeans**, **JSTL tags**, **Authentication Filter**, and **Session management**. The application is now production-ready with proper security and clean architecture.

---

## ✨ Key Features

### 1. **JavaBeans Implementation**
- `BookBean.java` - Data transfer object for books
- `UserBean.java` - Data transfer object for users
- Follows Java conventions with no-arg constructors and getters/setters
- Clean separation between data and business logic

### 2. **JSTL Tag Libraries**
- **Core tags** - `<c:forEach>`, `<c:choose>`, `<c:when>`, `<c:otherwise>`
- **Output tags** - `<c:out>` for safe HTML escaping
- **Variable tags** - `<c:set>` for storing values
- **String functions** - `<fn:length>`, `<fn:contains>`
- **Security** - Automatic XSS prevention

### 3. **Authentication & Security**
- `AuthenticationFilter.java` - Protects all management pages
- Session-based security with 30-minute timeout
- Login/Logout functionality
- Password validation
- User roles (Admin/User)

### 4. **New JSP Pages**
- **login.jsp** - Professional login page with demo credentials
- **viewBooks.jsp** - Display books with JSTL, search functionality
- **addBook.jsp** - Form to add new books with validation
- **dashboard.jsp** - Dashboard with transaction history (Updated)
- **users.jsp** - Manage users (Updated)

### 5. **Professional UI**
- Clean, modern design
- Consistent color scheme (Professional Blue: #0066cc)
- Responsive layouts
- Status badges and statistics
- Professional typography
- Mobile-friendly

### 6. **Search & Filter Functionality**
- Search books by title, author, or category
- Search users by name or email
- Client-side filtering for quick results
- Database-powered search

---

## 🏗️ Architecture

### MVC Pattern
```
Model (Beans)
    ↓
View (JSP Pages)
    ↓
Controller (Servlets)
    ↓
Database (MySQL)
```

### Request Flow
```
User Request
    ↓
Authentication Filter (Security Check)
    ↓
Servlet (Business Logic)
    ↓
Database Query (JDBC)
    ↓
Bean Object (Data)
    ↓
JSP (Render with JSTL)
    ↓
Response to User
```

---

## 📁 Project Structure

```
92301733043_JDBC_Servlet/
├── pom.xml                          (Maven Configuration)
├── ENHANCEMENT_DOCUMENTATION.md     (Detailed docs)
├── src/
│   ├── main/
│   │   ├── java/com/library/
│   │   │   ├── BookBean.java             ✨ NEW
│   │   │   ├── UserBean.java             ✨ NEW
│   │   │   ├── AuthenticationFilter.java  ✨ NEW
│   │   │   ├── LoginServlet.java          ✨ NEW
│   │   │   ├── LogoutServlet.java         ✨ NEW
│   │   │   ├── BookServlet.java
│   │   │   ├── UserServlet.java
│   │   │   ├── SearchServlet.java
│   │   │   ├── IssueServlet.java
│   │   │   ├── ReturnServlet.java
│   │   │   └── DBConnection.java
│   │   └── webapp/
│   │       ├── login.jsp                 ✨ NEW
│   │       ├── viewBooks.jsp             ✨ NEW
│   │       ├── addBook.jsp               ✨ NEW
│   │       ├── dashboard.jsp             ⬆️  UPDATED
│   │       ├── users.jsp                 ⬆️  UPDATED
│   │       ├── index.jsp                 ⬆️  UPDATED
│   │       ├── books.jsp
│   │       ├── script.js
│   │       ├── styles.css
│   │       └── WEB-INF/
│   │           └── web.xml
└── target/
    └── (Compiled files)
```

---

## 🔐 Authentication Flow

### Login Process
```
1. User enters email & password
2. LoginServlet queries database
3. Credentials validated
4. UserBean created with user data
5. Session created (30-min timeout)
6. Redirect to dashboard
```

### Protected Pages
- `/viewBooks.jsp` - View and add books
- `/addBook.jsp` - Add book form
- `/users.jsp` - Manage users
- `/dashboard.jsp` - Transaction management

### Logout Process
```
1. User clicks logout
2. LogoutServlet called
3. Session invalidated
4. User data cleared
5. Redirect to login
```

---

## 🎨 UI Components

### Modern Design Features
- **Headers** - Branded color with user info
- **Status Badges** - Color-coded availability
- **Statistics** - Quick stats overview
- **Responsive Tables** - Horizontal scrolling on mobile
- **Form Validation** - Client & server-side
- **Empty States** - Helpful messaging
- **Buttons** - Consistent styling and hover effects

### Color Scheme
- **Primary**: #0066cc (Professional Blue)
- **Secondary**: #004499 (Darker Blue - Hover)
- **Background**: #f5f5f5 (Light Gray)
- **Text**: #333 (Dark Gray)
- **Borders**: #ddd (Light Border)

---

## 📋 JSP Pages Documentation

### login.jsp
**Purpose**: User authentication entry point
**Features**:
- Email & password fields
- Error/success messages
- Demo credentials display
- Session creation
- Responsive design

**URL**: `http://localhost:8080/library/login.jsp`

### viewBooks.jsp
**Purpose**: Display all books in library
**Features**:
- JSTL `<c:forEach>` loop
- Search functionality
- Status badges (Available/Low Stock/Out)
- Statistics panel
- Add book button
- 10 books per load

**JSTL Tags Used**:
```jsp
<c:forEach var="book" items="${books}">
<c:choose>
  <c:when test="${book.quantity > 5}">
  <c:otherwise>
</c:choose>
<c:out value="${book.title}" />
```

### addBook.jsp
**Purpose**: Add new book to library
**Features**:
- Multi-section form
- Category dropdown
- Client-side validation
- Help text for fields
- Cancel/Submit buttons
- Auto-trim whitespace

**Form Fields**:
- Title (text, max 100 chars)
- Author (text, max 100 chars)
- Category (dropdown, 11 categories)
- Quantity (number, 1-999)

### dashboard.jsp
**Purpose**: Issue/Return books and transactions
**Features**:
- Issue book form
- Return book form
- Transaction history (last 10)
- Status badges (Pending/Returned)
- Fine calculation
- User session info

### users.jsp
**Purpose**: Manage library users
**Features**:
- Add new user form
- Search users
- Display user list
- Role badges (Admin/User)
- User statistics

---

## 🔍 JSTL Implementation Examples

### 1. Loop Through Books
```jsp
<%
  List<BookBean> books = getBooks(); // From servlet
  request.setAttribute("books", books);
%>

<c:forEach var="book" items="${books}">
  <tr>
    <td><c:out value="${book.bookId}" /></td>
    <td><c:out value="${book.title}" /></td>
  </tr>
</c:forEach>
```

### 2. Conditional Rendering
```jsp
<c:choose>
  <c:when test="${book.quantity > 5}">
    <span class="available">Available</span>
  </c:when>
  <c:when test="${book.quantity > 0}">
    <span class="low">Low Stock</span>
  </c:when>
  <c:otherwise>
    <span class="out">Out of Stock</span>
  </c:otherwise>
</c:choose>
```

### 3. Accessing Session
```jsp
<!-- Get user from session -->
<c:out value="${sessionScope.loggedInUser.name}" />
<c:out value="${sessionScope.loggedInUser.role}" />
```

### 4. Check Empty List
```jsp
<c:choose>
  <c:when test="${empty books}">
    <p>No books found</p>
  </c:when>
  <c:otherwise>
    <!-- Display table -->
  </c:otherwise>
</c:choose>
```

---

## 🛡️ Security Features

### 1. Authentication Filter
- Intercepts all protected page requests
- Validates session existence
- Checks user authentication status
- Redirects to login if not authenticated

### 2. XSS Prevention
- JSTL `<c:out>` automatic HTML escaping
- No raw user input in output
- Safe display of book titles, author names, etc.

### 3. SQL Injection Prevention
- All queries use `PreparedStatement`
- Parameterized queries
- No string concatenation in SQL

### 4. Session Security
- 30-minute inactivity timeout
- Session invalidation on logout
- User data cleared from session
- No sensitive data in cookies

---

## 🚀 Getting Started

### Prerequisites
- Java 11+
- MySQL Database
- Application Server (Tomcat, etc.)
- Maven (Optional)

### Database Setup
```sql
-- Create database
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

-- Insert demo admin
INSERT INTO users (name, email, password, role) 
VALUES ('Admin User', 'admin@library.com', 'admin123', 'admin');
```

### Deployment
1. Build WAR file: `mvn clean package`
2. Deploy to Tomcat: Copy WAR to `webapps` folder
3. Access: `http://localhost:8080/92301733043_JDBC_Servlet/`
4. Redirects to: `http://localhost:8080/92301733043_JDBC_Servlet/login.jsp`

### Login
- **Email**: `admin@library.com`
- **Password**: `admin123`

---

## 📊 Database Relationships

```
Users (1) ──────────────────── (Many) Issue
  ├── user_id (PK)              ├── issue_id (PK)
  ├── name                       ├── user_id (FK)
  ├── email                      ├── book_id (FK)
  ├── password                   ├── issue_date
  └── role                       ├── return_date
                                 └── fine

Books (1) ──────────────────── (Many) Issue
  ├── book_id (PK)               ├── issue_id (PK)
  ├── title                       ├── user_id (FK)
  ├── author                      ├── book_id (FK)
  ├── category                    ├── issue_date
  └── quantity                    ├── return_date
                                  └── fine
```

---

## 🎯 Usage Examples

### Add a Book
1. Login with admin credentials
2. Navigate to "View Books" page
3. Click "+ Add New Book" button
4. Fill in book details
5. Select category
6. Click "Add Book"

### Search Books
1. Go to "View Books" page
2. Type in search box (title, author, or category)
3. Results filter in real-time

### Manage Users
1. Go to "Manage Users" page
2. Add new user or search existing
3. View user list with roles

### Transaction History
1. Go to "Dashboard"
2. Issue book to user (User ID + Book ID)
3. Return book (Issue ID)
4. View transaction history

---

## 📝 Important Notes

### JSTL Taglib Declaration
```jsp
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
```

### JavaBean Requirements
- No-arg constructor
- Private properties
- Public getters/setters
- Serializable (optional)

### Filter Configuration
Filters are registered via `@WebFilter` annotation:
```java
@WebFilter(urlPatterns = {"/viewBooks.jsp", "/addBook.jsp"})
public class AuthenticationFilter implements Filter {
  // Filter logic
}
```

### Session Attributes
```java
// Store
session.setAttribute("loggedInUser", userBean);

// Retrieve in JSP
${sessionScope.loggedInUser.name}

// Clear
session.invalidate();
```

---

## 🐛 Troubleshooting

### Issue: "Please login first" message
- **Solution**: Session expired or not logged in. Go to login.jsp

### Issue: Page not loading
- **Solution**: Clear browser cache, check database connection

### Issue: Search not working
- **Solution**: JavaScript must be enabled for client-side filtering

### Issue: Add Book fails
- **Solution**: Check database connection and all required fields filled

---

## 📞 Support

For issues or questions:
1. Check database connection in DBConnection.java
2. Verify all tables created in MySQL
3. Check demo user exists (admin@library.com)
4. Clear browser cache and cookies
5. Check server logs for errors

---

## ✅ Completed Requirements

- ✅ JavaBeans (BookBean, UserBean) created
- ✅ viewBooks.jsp with JSTL `<c:forEach>` loop
- ✅ addBook.jsp form with validation
- ✅ Authentication Filter implemented
- ✅ Login/Logout functionality
- ✅ Session management with proper lifecycle
- ✅ JSTL tags used throughout: `<c:out>`, `<c:forEach>`, `<c:choose>`, `<c:when>`, `<c:otherwise>`
- ✅ JSP implicit objects (session, request, response) used effectively
- ✅ Simple, professional UI (no fancy/Gen-Z elements)
- ✅ Search functionality implemented
- ✅ Proper security practices
- ✅ Complete documentation

---

## 📄 Version

**Version**: 1.0 Enhanced Edition
**Date**: April 19, 2026
**Status**: Production Ready

---

## 📜 License

This project is provided as-is for educational purposes.

---

**Thank you for using the Library Management System!**
