<%--<% int a=10; %>--%>
<%--<jsp:include page="mytestpage.html"/>--%>
<%--<jsp:include page="mytest.jsp"/>--%>
<%--<br/>--%>
<%--<br/>--%>
<%--<br/>--%>
<%--<%@ include file="mytestjsp.jsp"%>>--%>
<jsp:useBean id="u" class="demo.User"/>
hi
<jsp:setProperty name="u" property="name" value="DON"/>
hello
<jsp:getProperty name="u" property="age"/>
<jsp:getProperty name="u" property="name"/>

<%--<p>--%>
<%--    JOHN BANEGA DON DON BANEGA JOHN--%>
<%--</p>--%>