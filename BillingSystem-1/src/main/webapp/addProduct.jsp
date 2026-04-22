<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Products</h1>
    <c:choose>
        <c:when test="${not empty product}">
            <form method="post" action="${pageContext.request.contextPath}/products">
                <input type="hidden" name="action" value="update" />
                <input type="hidden" name="id" value="${product.id}" />
                <label>Name</label>
                <input type="text" name="name" value="${product.name}" required>
                <label>Price</label>
                <input type="number" name="price" step="0.01" value="${product.price}" required>
                <label>Quantity</label>
                <input type="number" name="quantity" value="${product.quantity}" required>
                <button type="submit">Update Product</button>
            </form>
            <a href="${pageContext.request.contextPath}/products">Add New Product</a>
        </c:when>
        <c:otherwise>
            <form method="post" action="${pageContext.request.contextPath}/products">
                <label>Name</label>
                <input type="text" name="name" required>
                <label>Price</label>
                <input type="number" name="price" step="0.01" required>
                <label>Quantity</label>
                <input type="number" name="quantity" required>
                <button type="submit">Add Product</button>
            </form>
        </c:otherwise>
    </c:choose>

    <h2>Existing Products</h2>
    <table>
        <thead><tr><th>ID</th><th>Name</th><th>Price</th><th>Qty</th><th>Actions</th></tr></thead>
        <tbody>
        <c:forEach var="p" items="${products}">
            <tr>
                <td>${p.id}</td>
                <td>${p.name}</td>
                <td>${p.price}</td>
                <td>${p.quantity}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/products?action=edit&id=${p.id}">Edit</a>
                    <form method="post" action="${pageContext.request.contextPath}/products" style="display:inline">
                        <input type="hidden" name="action" value="delete" />
                        <input type="hidden" name="id" value="${p.id}" />
                        <button type="submit" onclick="return confirm('Delete this product?')">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
