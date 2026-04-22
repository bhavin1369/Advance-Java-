<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customers - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Customers</h1>
    <form method="post" action="${pageContext.request.contextPath}/customers">
        <label>Name</label>
        <input type="text" name="name" required>
        <label>Phone</label>
        <input type="text" name="phone">
        <button type="submit">Add Customer</button>
    </form>

    <h2>Existing Customers</h2>
    <table>
        <thead><tr><th>ID</th><th>Name</th><th>Phone</th></tr></thead>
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
</body>
</html>
