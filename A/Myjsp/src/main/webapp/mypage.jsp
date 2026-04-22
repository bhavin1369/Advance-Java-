<%
    String in =request.getParameter("mynum");
    if(in!=null)
    out.print("Your input("+in+") length" +in.length());
    else
    out.print("data not found");
%>
<%--creat a login page to validate user--%>