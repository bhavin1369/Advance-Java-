<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Bills - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>All Bills</h1>
    <a href="${pageContext.request.contextPath}/bills?action=create">Create Bill</a>
    <table>
        <thead><tr><th>ID</th><th>Customer</th><th>Total</th><th>Date</th></tr></thead>
        <tbody>
        <c:forEach var="b" items="${bills}">
            <tr>
                <td>${b.id}</td>
                <td>${b.customerId}</td>
                <td>${b.totalAmount}</td>
                <td><fmt:formatDate value="${b.date}" pattern="yyyy-MM-dd HH:mm"/></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
