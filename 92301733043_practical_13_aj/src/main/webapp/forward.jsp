<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forward Example</title>
</head>
<body>

<%
    // This code sets some attributes that will be available on the target page
    request.setAttribute("source", "forward.jsp");
    request.setAttribute("message", "This request was forwarded from forward.jsp");
    request.setAttribute("timestamp", java.time.LocalDateTime.now());
%>

<!-- Using jsp:forward to forward to target.jsp -->
<!-- The control is transferred completely to target.jsp -->
<!-- No output from this page will be sent to the browser -->
<jsp:forward page="target.jsp" />

</body>
</html>
