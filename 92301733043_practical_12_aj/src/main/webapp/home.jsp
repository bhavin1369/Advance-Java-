<%@ page import="com.example.auth.User" %>
<%@ page session="true" %>
<html>
<head>
    <title>Home</title>
</head>
<body>
<%
    User user = (User) session.getAttribute("user");
    java.sql.Timestamp prev = (java.sql.Timestamp) session.getAttribute("lastAccessPrevious");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<h2>Welcome, <%= user.getUsername() %></h2>
<p>Your role: <%= user.getRole() %></p>
<p>Last time you accessed: <%= (prev!=null)?prev.toString():"First login" %></p>
<p><a href="<%= request.getContextPath() %>/logout">Logout</a></p>
</body>
</html>
