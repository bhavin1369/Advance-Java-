<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Use JSP implicit objects only to avoid import/classpath issues in the IDE/static checker
    if (session != null) {
        session.invalidate();
    }
    response.sendRedirect("index.jsp");
%>
