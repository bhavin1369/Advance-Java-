<%@ page import="java.net.URLEncoder, javax.servlet.http.Cookie" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String username = request.getParameter("username");
    if (username == null || username.trim().isEmpty()) {
%>
<html>
<body>
<h3>No username provided. <a href="input.jsp">Go back</a></h3>
</body>
</html>
<%
    } else {
        // Encode the value to be safe for cookies
        String encoded = URLEncoder.encode(username, "UTF-8");
        Cookie cookie = new Cookie("username", encoded);
        cookie.setPath("/");
        cookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
        // Not setting HttpOnly/Secure to keep demo simple
        response.addCookie(cookie);
        response.sendRedirect("view.jsp");
    }
%>
