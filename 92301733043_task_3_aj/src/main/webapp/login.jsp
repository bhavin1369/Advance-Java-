<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // try to prefill username from cookie
    String cookieUser = "";
    javax.servlet.http.Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (javax.servlet.http.Cookie ck : cookies) {
            if ("user".equals(ck.getName())) {
                cookieUser = ck.getValue();
            }
        }
    }

    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Login</title>
</head>
<body>
    <h2>Login</h2>
    <% if (error != null) { %>
        <div style="color:red"><%= error %></div>
    <% } %>

    <form method="post" action="<%=request.getContextPath()%>/login">
        <label>Username: <input type="text" name="username" value="<%=cookieUser%>"/></label><br/>
        <label>Password: <input type="password" name="password"/></label><br/>
        <button type="submit">Login</button>
    </form>
</body>
</html>
