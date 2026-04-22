<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Bill - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Create Bill</h1>
    <form method="post" action="${pageContext.request.contextPath}/bills">
        <label>Customer ID</label>
        <input type="number" name="customerId" required>

        <h3>Products</h3>
        <table id="items">
            <thead><tr><th>Product</th><th>Qty</th></tr></thead>
            <tbody>
            <c:forEach var="p" items="${products}">
                <tr>
                    <td>
                        <input type="checkbox" name="productId" value="${p.id}"> ${p.name} (${p.price})
                    </td>
                    <td>
                        <input type="number" name="quantity" value="1" min="1">
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
        <button type="submit">Generate Bill</button>
    </form>
</div>
</body>
</html>
