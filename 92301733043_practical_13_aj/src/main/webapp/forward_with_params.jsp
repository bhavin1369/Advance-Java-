<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forward with Parameters</title>
</head>
<body>

<%
    // Get the form parameters
    String name = request.getParameter("name");
    String email = request.getParameter("email");

    // Validate parameters before using them
    if (name == null || name.trim().isEmpty()) {
        name = "Not provided";
    }
    if (email == null || email.trim().isEmpty()) {
        email = "Not provided";
    }

    // Set attributes for the target page
    request.setAttribute("userInfo", "User: " + name + ", Email: " + email);
    request.setAttribute("processedAt", "forward_with_params.jsp");
%>

<!-- Using jsp:forward with jsp:param to pass additional parameters -->
<jsp:forward page="target_with_params.jsp">
    <jsp:param name="name" value="<%= name %>" />
    <jsp:param name="email" value="<%= email %>" />
    <jsp:param name="processedBy" value="Parameter Forwarding Example" />
</jsp:forward>

</body>
</html>
