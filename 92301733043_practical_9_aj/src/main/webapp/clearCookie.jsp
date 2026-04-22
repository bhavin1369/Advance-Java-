<%@ page import="javax.servlet.http.Cookie" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    Cookie cookie = new Cookie("username", "");
    cookie.setPath("/");
    cookie.setMaxAge(0); // delete
    response.addCookie(cookie);
    response.sendRedirect("view.jsp");
%>
