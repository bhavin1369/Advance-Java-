<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Bill History - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/sidebar.jsp" %>
        <main class="main-content">
            <header class="header">
                <h2>Billing History</h2>
            </header>

            <div class="card">
                <h3>All Generated Bills</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Bill ID</th>
                            <th>Customer Name</th>
                            <th>Total Amount</th>
                            <th>Date & Time</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="b" items="${bills}">
                            <tr>
                                <td>#${b.id}</td>
                                <td>${b.customerName}</td>
                                <td style="font-weight: 600; color: var(--primary-color);">$<fmt:formatNumber value="${b.totalAmount}" minFractionDigits="2"/></td>
                                <td>${b.date}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</body>
</html>
