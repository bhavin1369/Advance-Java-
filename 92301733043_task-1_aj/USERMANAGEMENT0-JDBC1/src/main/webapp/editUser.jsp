<%@ page import="java.sql.*,db.DBConnection" %>

<%
  int id = Integer.parseInt(request.getParameter("id"));
  Connection con = DBConnection.getConnection();

  PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id=?");
  ps.setInt(1, id);
  ResultSet rs = ps.executeQuery();
  rs.next();
%>

<%@ include file="admin_navbar.jsp" %>

<form action="UpdateUserServlet" method="post">
  <input type="hidden" name="id" value="<%= id %>">

  Name: <input type="text" name="name" value="<%= rs.getString("name") %>"><br>
  Email: <input type="text" name="email" value="<%= rs.getString("email") %>"><br>

  Role:
  <select name="role">
    <option value="user">User</option>
    <option value="admin">Admin</option>
  </select><br>

  <input type="submit" value="Update">
</form>