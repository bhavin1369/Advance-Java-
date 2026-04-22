<%@ page import="java.sql.*,db.DBConnection" %>
<%@ include file="admin_navbar.jsp" %>


<%
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM users");
%>

<h2>User List</h2>

<%
    while(rs.next()) {
%>
<p>
    <%= rs.getInt("id") %> |
    <%= rs.getString("name") %> |
    <%= rs.getString("email") %> |
    <%= rs.getString("role") %>

    <a href="editUser.jsp?id=<%= rs.getInt("id") %>">Edit</a>
    <a href="DeleteUserServlet?id=<%= rs.getInt("id") %>">Delete</a>
</p>
<%
    }
%>