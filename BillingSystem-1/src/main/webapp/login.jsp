<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Smart Billing</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script>
        function onLoginSubmit(btn) {
            console.log('Submitting login form');
            btn.disabled = true;
            btn.innerText = 'Logging in...';
            return true; // allow submit
        }
    </script>
</head>
<body>
<div class="container">
    <h2>Smart Billing - Login</h2>
    <c:if test="${not empty error}">
        <div class="error" role="alert">${error}</div>
    </c:if>
    <form method="post" action="${pageContext.request.contextPath}/login" onsubmit="return onLoginSubmit(this.querySelector('button[type=submit]'))">
        <label for="username">Username</label>
        <input id="username" type="text" name="username" required>
        <label for="password">Password</label>
        <input id="password" type="password" name="password" required>
        <label><input type="checkbox" name="remember"> Remember me</label>
        <button type="submit">Login</button>
    </form>
</div>
</body>
</html>
