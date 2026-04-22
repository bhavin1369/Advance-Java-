<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.auth.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Account</title>
</head>
<body>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<h2>Welcome, <%= user.getFirstName() != null ? user.getFirstName() : user.getUsername() %>!</h2>
<p>Username: <%= user.getUsername() %></p>
<p>Full name: <%= user.getFirstName() != null ? user.getFirstName() + " " + (user.getLastName() != null ? user.getLastName() : "") : "N/A" %></p>
<p><a href="<%= request.getContextPath() %>/logout">Logout</a></p>
</body>
</html>
