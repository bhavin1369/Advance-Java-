<%@ include file="admin_navbar.jsp" %>

<form action="AddUserServlet" method="post">
  Name: <input type="text" name="name"><br>
  Email: <input type="text" name="email"><br>
  Password: <input type="text" name="password"><br>
  Role:
  <select name="role">
    <option value="user">User</option>
    <option value="admin">Admin</option>
  </select><br>

  <input type="submit" value="Add User">
</form>