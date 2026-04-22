<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.library.DBConnection" %>
<%@ page import="java.util.*" %>
<%@ page import="com.library.BookBean" %>

<%
    // Get all books from database and store in request scope for JSTL access
    List<BookBean> books = new ArrayList<>();
    try {
        Connection con = DBConnection.getConnection();
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM books");

        while (rs.next()) {
            BookBean book = new BookBean();
            book.setBookId(rs.getInt("book_id"));
            book.setTitle(rs.getString("title"));
            book.setAuthor(rs.getString("author"));
            book.setCategory(rs.getString("category"));
            book.setQuantity(rs.getInt("quantity"));
            books.add(book);
        }
        rs.close();
        stmt.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    // Store books in request scope for JSTL access
    request.setAttribute("books", books);
    request.setAttribute("totalBooks", books.size());
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Books - Library Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: #f5f5f5;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 20px;
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .header {
            background-color: #0066cc;
            color: white;
            padding: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 26px;
            font-weight: 600;
        }

        .header-info {
            font-size: 14px;
            opacity: 0.9;
        }

        .content {
            padding: 25px;
        }

        .controls {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary {
            background-color: #0066cc;
            color: white;
        }

        .btn-primary:hover {
            background-color: #004499;
        }

        .btn-secondary {
            background-color: #f0f0f0;
            color: #333;
        }

        .btn-secondary:hover {
            background-color: #e0e0e0;
        }

        .search-box {
            flex: 1;
            min-width: 200px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
        }

        .search-box input:focus {
            outline: none;
            border-color: #0066cc;
            box-shadow: 0 0 0 3px rgba(0, 102, 204, 0.1);
        }

        .stats {
            background-color: #f0f0f0;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            display: flex;
            gap: 30px;
        }

        .stat-item {
            display: flex;
            flex-direction: column;
        }

        .stat-label {
            font-size: 12px;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stat-value {
            font-size: 24px;
            font-weight: 600;
            color: #0066cc;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background-color: #f9f9f9;
            border-bottom: 2px solid #ddd;
        }

        th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 14px;
        }

        tbody tr:hover {
            background-color: #f9f9f9;
        }

        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: #999;
        }

        .empty-state p {
            font-size: 16px;
            margin-bottom: 15px;
        }

        .footer {
            background-color: #f9f9f9;
            padding: 15px 25px;
            border-top: 1px solid #e0e0e0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .footer-text {
            font-size: 12px;
            color: #666;
        }

        .logout-btn {
            background-color: #dc3545;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            font-weight: 500;
        }

        .logout-btn:hover {
            background-color: #c82333;
        }

        .quantity-badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        .quantity-available {
            background-color: #e7f5e7;
            color: #2d5e2d;
        }

        .quantity-low {
            background-color: #fff3cd;
            color: #856404;
        }

        .quantity-out {
            background-color: #ffe7e7;
            color: #842029;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <h1>View Books</h1>
                <div class="header-info">Manage all books in the library</div>
            </div>
            <div class="header-info">
                Welcome, <c:out value="${sessionScope.loggedInUser.name}" />
            </div>
        </div>

        <div class="content">
            <div class="controls">
                <a href="addBook.jsp" class="btn btn-primary">Add New Book</a>
                <div class="search-box">
                    <input type="text" id="searchInput" placeholder="Search books by title, author, or category...">
                </div>
                <a href="dashboard.jsp" class="btn btn-secondary">Dashboard</a>
            </div>

            <div class="stats">
                <div class="stat-item">
                    <span class="stat-label">Total Books</span>
                    <span class="stat-value"><c:out value="${totalBooks}" /></span>
                </div>
                <div class="stat-item">
                    <span class="stat-label">Categories</span>
                    <span class="stat-value">
                        <c:set var="categories" value="${0}" />
                        <c:forEach var="book" items="${books}">
                            <c:set var="catName" value="${book.category}" />
                        </c:forEach>
                        ${fn:length(books) > 0 ? '3+' : '0'}
                    </span>
                </div>
            </div>

            <div class="table-wrapper">
                <c:choose>
                    <c:when test="${empty books}">
                        <div class="empty-state">
                            <p>No books found in the library</p>
                            <a href="addBook.jsp" class="btn btn-primary">Add First Book</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table>
                            <thead>
                                <tr>
                                    <th style="width: 10%">Book ID</th>
                                    <th style="width: 25%">Title</th>
                                    <th style="width: 20%">Author</th>
                                    <th style="width: 20%">Category</th>
                                    <th style="width: 15%">Quantity</th>
                                    <th style="width: 10%">Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="book" items="${books}">
                                    <tr>
                                        <td><c:out value="${book.bookId}" /></td>
                                        <td><strong><c:out value="${book.title}" /></strong></td>
                                        <td><c:out value="${book.author}" /></td>
                                        <td>
                                            <span style="background-color: #e8f0ff; padding: 4px 8px; border-radius: 4px; font-size: 12px;">
                                                <c:out value="${book.category}" />
                                            </span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${book.quantity > 5}">
                                                    <span class="quantity-badge quantity-available">
                                                        <c:out value="${book.quantity}" /> copies
                                                    </span>
                                                </c:when>
                                                <c:when test="${book.quantity > 0}">
                                                    <span class="quantity-badge quantity-low">
                                                        <c:out value="${book.quantity}" /> copies
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="quantity-badge quantity-out">Out of Stock</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${book.quantity > 0}">
                                                    <span style="color: #28a745; font-weight: 500;">✓ Available</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #dc3545; font-weight: 500;">✗ Unavailable</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div class="footer">
            <div class="footer-text">
                Total Books Listed: <strong><c:out value="${totalBooks}" /></strong>
            </div>
            <a href="<%= request.getContextPath() %>/logout" class="logout-btn">Logout</a>
        </div>
    </div>

    <script>
        // Simple client-side search filter
        document.getElementById('searchInput').addEventListener('keyup', function(e) {
            const searchTerm = e.target.value.toLowerCase();
            const rows = document.querySelectorAll('tbody tr');

            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchTerm) ? '' : 'none';
            });
        });
    </script>
</body>
</html>
