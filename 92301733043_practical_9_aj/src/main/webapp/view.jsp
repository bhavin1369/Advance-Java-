<%@ page import="java.net.URLDecoder, javax.servlet.http.Cookie" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%!
    // minimal HTML escape helper
    public String escapeHtml(String s) {
        if (s == null) return null;
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#x27;");
    }
%>
<html>
<body>
<h2>View Cookie</h2>
<%
    Cookie[] cookies = request.getCookies();
    String username = null;
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("username".equals(c.getName())) {
                username = URLDecoder.decode(c.getValue(), "UTF-8");
                break;
            }
        }
    }
    if (username != null) {
%>
<p>Username from cookie: <strong><%= escapeHtml(username) %></strong></p>
<p><a href="clearCookie.jsp">Clear Cookie</a></p>
<%
    } else {
%>
<p>No username cookie set. <a href="input.jsp">Set one</a></p>
<%
    }
%>
<p><a href="index.jsp">Home</a></p>
</body>
</html>
