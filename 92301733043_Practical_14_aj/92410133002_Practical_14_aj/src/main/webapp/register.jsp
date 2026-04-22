<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<body>

<h2>User Registration</h2>

<form action="register" method="post">
    Full Name: <input type="text" name="fullname" required><br><br>
    Email: <input type="email" name="email" required><br><br>
    Password: <input type="password" name="password" required><br><br>

    <input type="submit" value="Register">
</form>

<br>
<a href="login.jsp">Login Here</a>

</body>
</html>