<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Enter name</title>
</head>
<body>
<h2>Enter your name</h2>
<form action="setSession.jsp" method="post">
    <label for="username">Name:</label>
    <input type="text" id="username" name="username" required />
    <button type="submit">Save to session</button>
</form>
</body>
</html>
