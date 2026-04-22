<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/sidebar.jsp" %>
        <main class="main-content">
            <header class="header">
                <h2>Dashboard</h2>
                <p>Welcome, <strong>${user.username}</strong></p>
            </header>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.5rem;">
                <div class="card" style="border-left: 4px solid var(--primary-color);">
                    <h3>Add Products</h3>
                    <p>Manage your inventory easily.</p>
                    <a href="products" class="btn btn-primary" style="display: inline-block; width: auto; text-decoration: none; margin-top: 10px;">Go to Products</a>
                </div>
                <div class="card" style="border-left: 4px solid var(--secondary-color);">
                    <h3>Add Customer</h3>
                    <p>Register new regular customers.</p>
                    <a href="customers" class="btn btn-success" style="display: inline-block; width: auto; text-decoration: none; margin-top: 10px;">Go to Customers</a>
                </div>
                <div class="card" style="border-top: 4px solid var(--primary-color);">
                    <h3>Billing</h3>
                    <p>Generate new invoices.</p>
                    <a href="billing" class="btn btn-primary" style="display: inline-block; width: auto; text-decoration: none; margin-top: 10px;">New Bill</a>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
