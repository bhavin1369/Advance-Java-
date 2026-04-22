<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Management - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/sidebar.jsp" %>
        <main class="main-content">
            <header class="header">
                <h2>Customer Management</h2>
            </header>

            <div class="card">
                <h3>Register New Customer</h3>
                <form action="customers" method="post" style="display: grid; grid-template-columns: 1fr 1fr auto; gap: 1rem; align-items: end;">
                    <div class="form-group" style="margin-bottom: 0;">
                        <label>Customer Name</label>
                        <input type="text" name="name" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 0;">
                        <label>Phone Number</label>
                        <input type="text" name="phone" required>
                    </div>
                    <button type="submit" class="btn btn-success">Add Customer</button>
                </form>
            </div>

            <div class="card" style="margin-top: 2rem;">
                <h3>Customer Records</h3>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Phone</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${customers}">
                            <tr>
                                <td>${c.id}</td>
                                <td>${c.name}</td>
                                <td>${c.phone}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</body>
</html>
