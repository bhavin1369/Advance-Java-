<%@ page import="java.sql.*" %>
<%@ page import="com.library.DBConnection" %>
<%@ page import="com.library.UserBean" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Library Management System</title>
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
            max-width: 1200px;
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

        .nav-links {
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

        .btn-danger {
            background-color: #dc3545;
            color: white;
        }

        .btn-danger:hover {
            background-color: #c82333;
        }

        .section {
            margin-bottom: 30px;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 6px;
            border: 1px solid #e0e0e0;
        }

        .section h2 {
            font-size: 18px;
            color: #0066cc;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
            font-size: 14px;
        }

        input[type="number"],
        input[type="text"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        input[type="number"]:focus,
        input[type="text"]:focus {
            outline: none;
            border-color: #0066cc;
            box-shadow: 0 0 0 3px rgba(0, 102, 204, 0.1);
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        @media (max-width: 768px) {
            .form-row {
                grid-template-columns: 1fr;
            }
        }

        button[type="submit"] {
            background-color: #0066cc;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
        }

        button[type="submit"]:hover {
            background-color: #004499;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background-color: #f0f0f0;
            border-bottom: 2px solid #ddd;
        }

        th {
            padding: 12px;
            text-align: left;
            font-weight: 600;
            color: #333;
            font-size: 13px;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 14px;
        }

        tbody tr:hover {
            background-color: #f0f0f0;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }

        .status-returned {
            background-color: #d4edda;
            color: #155724;
        }

        .empty-state {
            text-align: center;
            padding: 30px;
            color: #999;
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
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <h1>Dashboard</h1>
                <div class="header-info">Issue & Return Books</div>
            </div>
            <div class="header-info">
                Welcome, <c:out value="${sessionScope.loggedInUser.name}" />
            </div>
        </div>

        <div class="content">
            <div class="nav-links">
                <a href="viewBooks.jsp" class="btn btn-primary">View Books</a>
                <a href="users.jsp" class="btn btn-secondary">Manage Users</a>
                <a href="<%= request.getContextPath() %>/logout" class="btn btn-danger">Logout</a>
            </div>

            <!-- Issue Book Section -->
            <div class="section">
                <h2>Issue Book to User</h2>
                <form method="post" action="<%= request.getContextPath() %>/issueBook">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="user_id">User ID *</label>
                            <input type="number" id="user_id" name="user_id" min="1" required>
                        </div>
                        <div class="form-group">
                            <label for="book_id">Book ID *</label>
                            <input type="number" id="book_id" name="book_id" min="1" required>
                        </div>
                    </div>
                    <button type="submit">Issue Book</button>
                </form>
            </div>

            <!-- Return Book Section -->
            <div class="section">
                <h2>Return Book</h2>
                <form method="post" action="<%= request.getContextPath() %>/returnBook">
                    <div class="form-group">
                        <label for="issue_id">Issue ID *</label>
                        <input type="number" id="issue_id" name="issue_id" min="1" required>
                    </div>
                    <button type="submit">Return Book</button>
                </form>
            </div>

            <!-- Transaction History Section -->
            <div class="section">
                <h2>Transaction History</h2>
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>Issue ID</th>
                                <th>User ID</th>
                                <th>Book ID</th>
                                <th>Issue Date</th>
                                <th>Return Date</th>
                                <th>Status</th>
                                <th>Fine</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                try {
                                    Connection con = DBConnection.getConnection();
                                    String sql = "SELECT * FROM issue ORDER BY issue_date DESC LIMIT 10";
                                    PreparedStatement ps = con.prepareStatement(sql);
                                    ResultSet rs = ps.executeQuery();
                                    boolean hasRecords = false;
                                    while (rs.next()) {
                                        hasRecords = true;
                                        String returnDate = rs.getString("return_date");
                                        String status = returnDate == null || returnDate.isEmpty() ? "Pending" : "Returned";
                                        String statusClass = returnDate == null || returnDate.isEmpty() ? "status-pending" : "status-returned";
                                        int fine = rs.getInt("fine");
                            %>
                            <tr>
                                <td><%= rs.getInt("issue_id") %></td>
                                <td><%= rs.getInt("user_id") %></td>
                                <td><%= rs.getInt("book_id") %></td>
                                <td><%= rs.getDate("issue_date") %></td>
                                <td><%= returnDate != null && !returnDate.isEmpty() ? returnDate : "-" %></td>
                                <td><span class="status-badge <%= statusClass %>"><%= status %></span></td>
                                <td><%= fine > 0 ? "Rs " + fine : "-" %></td>
                            </tr>
                            <%
                                    }
                                    if (!hasRecords) {
                            %>
                            <tr>
                                <td colspan="7" class="empty-state">No transactions found</td>
                            </tr>
                            <%
                                    }
                                    ps.close();
                                    con.close();
                                } catch (Exception e) {
                                    e.printStackTrace();
                            %>
                            <tr>
                                <td colspan="7" class="empty-state">Error loading data</td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="footer">
            <div class="footer-text">© 2026 Library Management System - Professional Edition</div>
        </div>
    </div>
</body>
</html>
