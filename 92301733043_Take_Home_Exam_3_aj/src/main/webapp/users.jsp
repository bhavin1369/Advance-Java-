<%@ page import="java.sql.*" %>
<%@ page import="com.library.DBConnection" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - Library Management System</title>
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

        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        input:focus,
        select:focus {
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

        .search-controls {
            display: flex;
            gap: 10px;
        }

        .search-controls input {
            flex: 1;
        }

        .search-controls button {
            flex: 0 0 auto;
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

        .empty-state {
            text-align: center;
            padding: 30px;
            color: #999;
        }

        .role-badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        .role-admin {
            background-color: #fee;
            color: #d32f2f;
        }

        .role-user {
            background-color: #eef;
            color: #1976d2;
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
                <h1>Manage Users</h1>
                <div class="header-info">Add and manage library system users</div>
            </div>
            <div class="header-info">
                Welcome, <c:out value="${sessionScope.loggedInUser.name}" />
            </div>
        </div>

        <div class="content">
            <div class="nav-links">
                <a href="viewBooks.jsp" class="btn btn-secondary">View Books</a>
                <a href="dashboard.jsp" class="btn btn-secondary">Dashboard</a>
                <a href="<%= request.getContextPath() %>/logout" class="btn btn-secondary">Logout</a>
            </div>

            <!-- Add User Section -->
            <div class="section">
                <h2>Add New User</h2>
                <form method="POST" action="<%= request.getContextPath() %>/addUser">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="name">Full Name *</label>
                            <input type="text" id="name" name="name" required placeholder="Enter full name">
                        </div>
                        <div class="form-group">
                            <label for="email">Email Address *</label>
                            <input type="email" id="email" name="email" required placeholder="Enter email">
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="password">Password *</label>
                            <input type="password" id="password" name="password" required placeholder="Enter password">
                        </div>
                        <div class="form-group">
                            <label for="role">Role *</label>
                            <select id="role" name="role" required>
                                <option value="">-- Select Role --</option>
                                <option value="admin">Admin</option>
                                <option value="user">User</option>
                            </select>
                        </div>
                    </div>

                    <button type="submit">Add User</button>
                </form>
            </div>

            <!-- Search Section -->
            <div class="section">
                <h2>Search Users</h2>
                <form method="GET">
                    <div class="search-controls">
                        <input type="text" name="search" placeholder="Search by name or email..."
                               value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                        <button type="submit">Search</button>
                    </div>
                </form>
            </div>

            <!-- Users List Section -->
            <div class="section">
                <h2>All Users</h2>
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th style="width: 15%">User ID</th>
                                <th style="width: 30%">Name</th>
                                <th style="width: 35%">Email</th>
                                <th style="width: 20%">Role</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                String searchQuery = request.getParameter("search");
                                try {
                                    Connection con = DBConnection.getConnection();
                                    String sql = "SELECT * FROM users";
                                    if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                                        sql += " WHERE name LIKE ? OR email LIKE ?";
                                    }
                                    sql += " ORDER BY user_id DESC";
                                    PreparedStatement ps = con.prepareStatement(sql);
                                    if (searchQuery != null && !searchQuery.trim().isEmpty()) {
                                        String searchPattern = "%" + searchQuery + "%";
                                        ps.setString(1, searchPattern);
                                        ps.setString(2, searchPattern);
                                    }
                                    ResultSet rs = ps.executeQuery();
                                    boolean hasUsers = false;
                                    while (rs.next()) {
                                        hasUsers = true;
                                        String role = rs.getString("role");
                                        String roleClass = role.equals("admin") ? "role-admin" : "role-user";
                            %>
                            <tr>
                                <td><strong><%= rs.getInt("user_id") %></strong></td>
                                <td><%= rs.getString("name") %></td>
                                <td><%= rs.getString("email") %></td>
                                <td><span class="role-badge <%= roleClass %>"><%= role.toUpperCase() %></span></td>
                            </tr>
                            <%
                                    }
                                    if (!hasUsers) {
                            %>
                            <tr>
                                <td colspan="4" class="empty-state">No users found</td>
                            </tr>
                            <%
                                    }
                                    ps.close();
                                    con.close();
                                } catch (Exception e) {
                                    e.printStackTrace();
                            %>
                            <tr>
                                <td colspan="4" class="empty-state">Error loading users</td>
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
