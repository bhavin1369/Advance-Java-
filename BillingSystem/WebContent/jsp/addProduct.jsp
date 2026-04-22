<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Products - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/sidebar.jsp" %>
        <main class="main-content">
            <header class="header">
                <h2>Product Management</h2>
            </header>

            <div class="card">
                <h3>${product != null ? 'Edit' : 'Add'} Product</h3>
                <form action="products" method="post" style="display: grid; grid-template-columns: 1fr 1fr 1fr auto; gap: 1rem; align-items: end;">
                    <input type="hidden" name="id" value="${product.id}">
                    <div class="form-group" style="margin-bottom: 0;">
                        <label>Product Name</label>
                        <input type="text" name="name" value="${product.name}" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 0;">
                        <label>Price</label>
                        <input type="number" step="0.01" name="price" value="${product.price}" required>
                    </div>
                    <div class="form-group" style="margin-bottom: 0;">
                        <label>Quantity</label>
                        <input type="number" name="quantity" value="${product.quantity}" required>
                    </div>
                    <button type="submit" class="btn btn-primary">${product != null ? 'Update' : 'Add'}</button>
                </form>
            </div>

            <div class="card" style="margin-top: 2rem;">
                <h3>Product List</h3>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Price</th>
                            <th>Stock</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${products}">
                            <tr>
                                <td>${p.id}</td>
                                <td>${p.name}</td>
                                <td>$${p.price}</td>
                                <td>${p.quantity}</td>
                                <td>
                                    <a href="products?action=edit&id=${p.id}" style="color: var(--primary-color);">Edit</a> |
                                    <a href="products?action=delete&id=${p.id}" style="color: #ef4444;" onclick="return confirm('Are you sure?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</body>
</html>
