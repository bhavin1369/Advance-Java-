<%@ page import="java.sql.*" %>
<%@ page import="com.library.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Books - Library System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f5f5f5;
            font-family: Arial, sans-serif;
            padding: 20px;
        }
        .container {
            max-width: 900px;
            background-color: white;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        h1 {
            color: #333;
            margin-bottom: 30px;
            font-size: 24px;
            border-bottom: 2px solid #0066cc;
            padding-bottom: 10px;
        }
        h2 {
            color: #0066cc;
            margin-top: 30px;
            margin-bottom: 15px;
            font-size: 18px;
            border-bottom: 1px solid #e0e0e0;
            padding-bottom: 8px;
        }
        .form-section {
            margin-bottom: 30px;
            padding: 15px;
            background-color: #f9f9f9;
            border-left: 4px solid #0066cc;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: bold;
        }
        input, select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-family: Arial, sans-serif;
        }
        button {
            background-color: #0066cc;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        button:hover {
            background-color: #004499;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        table thead {
            background-color: #f0f0f0;
            border-bottom: 2px solid #0066cc;
        }
        table th {
            padding: 12px;
            text-align: left;
            color: #333;
            font-weight: bold;
        }
        table td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
        }
        table tbody tr:hover {
            background-color: #f9f9f9;
        }
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            color: #0066cc;
            text-decoration: none;
            font-weight: bold;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        .search-section {
            margin-bottom: 30px;
            padding: 15px;
            background-color: #f9f9f9;
            border-left: 4px solid #0066cc;
        }
        .form-row {
            display: flex;
            gap: 10px;
            align-items: flex-end;
        }
        .form-row > div {
            flex: 1;
        }
        .form-row button {
            width: 100%;
        }
        .no-data {
            text-align: center;
            color: #999;
            padding: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="index.jsp" class="back-link">← Back to Home</a>

        <h1>Manage Books</h1>

        <!-- Add Book Form -->
        <div class="form-section">
            <h2>Add New Book</h2>
            <form action="addBook" method="post">
                <div class="form-group">
                    <label for="title">Book Title *</label>
                    <input type="text" id="title" name="title" required>
                </div>
                <div class="form-group">
                    <label for="author">Author *</label>
                    <input type="text" id="author" name="author" required>
                </div>
                <div class="form-group">
                    <label for="category">Category *</label>
                    <input type="text" id="category" name="category" required>
                </div>
                <div class="form-group">
                    <label for="quantity">Quantity *</label>
                    <input type="number" id="quantity" name="quantity" min="1" required>
                </div>
                <button type="submit">Add Book</button>
            </form>
        </div>

        <!-- Search Books -->
        <div class="search-section">
            <h2>Search Books</h2>
            <form method="get">
                <div class="form-row">
                    <div>
                        <input type="text" name="search" placeholder="Search by title, author, or category..."
                               value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                    </div>
                    <div>
                        <button type="submit">Search</button>
                    </div>
                </div>
            </form>
        </div>

        <!-- Display Books -->
        <h2>All Books</h2>
        <table>
            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Category</th>
                    <th>Quantity</th>
                </tr>
            </thead>
            <tbody>
                <%
                    String searchQuery = request.getParameter("search");
                    try {
                        Connection con = DBConnection.getConnection();
                        String sql = "SELECT * FROM books";
                        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                            sql += " WHERE title LIKE ? OR author LIKE ? OR category LIKE ?";
                        }
                        PreparedStatement ps = con.prepareStatement(sql);
                        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                            String searchPattern = "%" + searchQuery + "%";
                            ps.setString(1, searchPattern);
                            ps.setString(2, searchPattern);
                            ps.setString(3, searchPattern);
                        }
                        ResultSet rs = ps.executeQuery();
                        boolean hasBooks = false;
                        while (rs.next()) {
                            hasBooks = true;
                %>
                <tr>
                    <td><%= rs.getInt("book_id") %></td>
                    <td><%= rs.getString("title") %></td>
                    <td><%= rs.getString("author") %></td>
                    <td><%= rs.getString("category") %></td>
                    <td><%= rs.getInt("quantity") %></td>
                </tr>
                <%
                        }
                        if (!hasBooks) {
                %>
                <tr>
                    <td colspan="5" class="no-data">No books found</td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                %>
                <tr>
                    <td colspan="5" class="no-data">Error loading books</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
