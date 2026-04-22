<%@ page import="javax.servlet.http.HttpServletRequest,javax.servlet.http.HttpServletResponse,javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    HttpServletRequest req = (HttpServletRequest) pageContext.getRequest();
    HttpServletResponse res = (HttpServletResponse) pageContext.getResponse();
    HttpSession sess = req.getSession(true);

    // Get the value from the request and store it in the session
    String username = req.getParameter("username");
    if (username != null) {
        sess.setAttribute("username", username);
        // Redirect to view page
        res.sendRedirect("viewSession.jsp");
    } else {
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error</title>
</head>
<body>
<p>No username provided. <a href="index.jsp">Go back</a></p>
</body>
</html>
<%
    }
%>
