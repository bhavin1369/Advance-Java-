<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Session value</title>
</head>
<body>
<%
    String username = (String) session.getAttribute("username");
    String remote = request.getRemoteAddr();
    boolean devLink = "true".equals(request.getParameter("dev")) || "127.0.0.1".equals(remote) || "0:0:0:0:0:0:0:1".equals(remote);
    if (username != null) {
%>
    <h2>Welcome, <%= username %>!</h2>
    <p><a href="logout.jsp">Logout (invalidate session)</a></p>
    <% if (devLink) { %>
        <p><a href="debugSession.jsp">View session attributes (dev)</a></p>
    <% } %>
<%
    } else {
%>
    <p>No session value found. <a href="index.jsp">Set your name</a></p>
<%
    }
%>
</body>
</html>
