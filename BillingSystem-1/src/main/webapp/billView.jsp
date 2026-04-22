<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bill Details - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Bill #${bill.id}</h1>
    <p>Customer: ${bill.customerId}</p>
    <p>Date: <fmt:formatDate value="${bill.date}" pattern="yyyy-MM-dd HH:mm"/></p>
    <h2>Items</h2>
    <table>
        <thead><tr><th>Product ID</th><th>Qty</th><th>Price</th><th>Line Total</th></tr></thead>
        <tbody>
        <c:forEach var="it" items="${bill.items}">
            <tr>
                <td>${it.productId}</td>
                <td>${it.quantity}</td>
                <td>${it.price}</td>
                <td>${it.price * it.quantity}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <h3>Total: ${bill.totalAmount}</h3>
    <a href="${pageContext.request.contextPath}/bills">Back to bills</a>
</div>
</body>
</html>
