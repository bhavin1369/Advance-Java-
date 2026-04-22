<%@ page import="javax.servlet.http.HttpServletRequest,javax.servlet.http.HttpSession,javax.servlet.http.Cookie,java.util.Enumeration" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Dev-only session dumper. Accessible if request comes from localhost or if ?dev=true is passed.
    HttpServletRequest req = request;
    HttpSession sess = req.getSession(false);
    String remote = req.getRemoteAddr();
    boolean allowed = "true".equals(req.getParameter("dev")) || "127.0.0.1".equals(remote) || "0:0:0:0:0:0:0:1".equals(remote);
    if (!allowed) {
%>
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Session dump - denied</title></head>
<body>
<h2>Debug access denied</h2>
<p>To view the session dump, either access this page from the server (localhost) or add <code>?dev=true</code> to the URL. This page is for development use only.</p>
</body>
</html>
<%
    } else {
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Session dump</title>
    <style>body{font-family:Arial,Helvetica,sans-serif} li{margin-bottom:.25rem}</style>
</head>
<body>
<h2>Session dump</h2>
<p>Remote address: <%= remote %></p>
<%
    if (sess == null) {
%>
    <p>No session exists.</p>
<%
    } else {
%>
    <p>Session ID: <%= sess.getId() %></p>
    <p>Created: <%= new java.util.Date(sess.getCreationTime()) %></p>
    <p>Last accessed: <%= new java.util.Date(sess.getLastAccessedTime()) %></p>
    <h3>Attributes</h3>
    <ul>
    <%
        Enumeration<String> names = sess.getAttributeNames();
        if (!names.hasMoreElements()) {
    %>
        <li><em>(no attributes)</em></li>
    <%
        } else {
            while (names.hasMoreElements()) {
                String n = names.nextElement();
                Object v = sess.getAttribute(n);
    %>
        <li><strong><%= n %></strong>: <%= (v==null?"null":v.toString()) %> (<%= (v==null?"null":v.getClass().getName()) %>)</li>
    <%
            }
        }
    %>
    </ul>
<%
    }
    // Show the JSESSIONID cookie (if present) for convenience
    Cookie[] cookies = req.getCookies();
    String jsid = null;
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("JSESSIONID".equals(c.getName())) jsid = c.getValue();
        }
    }
%>
    <p>JSESSIONID cookie (browser-side): <%= (jsid==null?"(none)":jsid) %></p>
</body>
</html>
<%
    }
%>
