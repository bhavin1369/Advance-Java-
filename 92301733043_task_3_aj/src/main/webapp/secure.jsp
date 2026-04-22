<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String user = null;
    javax.servlet.http.HttpSession sess = request.getSession(false);
    if (sess != null) {
        Object u = sess.getAttribute("username");
        if (u != null) user = u.toString();
    }
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"/><title>Secure Area</title></head>
<body>
    <h2>Welcome, <%=user%></h2>
    <p><a href="<%=request.getContextPath()%>/logout">Logout</a></p>
</body>
</html>
