<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Search User by DOB</title>
</head>
<body>

<h2>Search User by DOB</h2>

<form action="SearchResult" method="post">
    Enter DOB: <input type="date" name="dob" required />
    <input type="submit" value="Search" />
</form>

<hr>

<h3>Results:</h3>

<%
    List<ResultSet> results = (List<ResultSet>) request.getAttribute("results");

    if (results != null && !results.isEmpty()) {
%>
<table border="1">
    <tr>
        <th>Name</th>
        <th>Email ID</th>
        <th>DOB</th>
    </tr>

    <%
        for (ResultSet rs : results) {
            while (rs.next()) {
    %>
    <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("emailid") %></td>
        <td><%= rs.getDate("dob") %></td>
    </tr>
    <%
            }
        }
    } else {
    %>
    <p>No results found</p>
    <%
        }
    %>

</table>

</body>
</html>