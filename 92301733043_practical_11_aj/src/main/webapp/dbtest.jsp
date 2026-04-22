<%@ page import="java.io.InputStream,java.util.Properties,java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>DB Test</title>
</head>
<body>
<h2>Database connectivity test</h2>
<%
    Properties props = new Properties();
    try (InputStream in = application.getResourceAsStream("/WEB-INF/classes/db.properties")) {
        if (in == null) {
            out.println("Could not find db.properties in WEB-INF/classes. Check that it exists and is on classpath.");
            return;
        }
        props.load(in);
    } catch (Exception e) {
        out.println("Failed to load db.properties: " + e.getMessage());
        return;
    }

    String url = props.getProperty("jdbc.url");
    String user = props.getProperty("jdbc.user");
    String pass = props.getProperty("jdbc.password");

    out.println("Using JDBC URL: " + url + "<br>");
    out.println("Using DB user: " + user + "<br><br>");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException cnfe) {
        out.println("MySQL driver not found on classpath: " + cnfe.getMessage());
        return;
    }

    try (Connection conn = DriverManager.getConnection(url, user, pass)) {
        out.println("Connection successful.<br>");
        String sql = "SELECT COUNT(*) AS cnt FROM users";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                out.println("users table row count: " + rs.getInt("cnt") + "<br>");
            }
        }

        // show one user row (if exists)
        try (PreparedStatement ps2 = conn.prepareStatement("SELECT username, first_name, last_name FROM users LIMIT 1");
             ResultSet rs2 = ps2.executeQuery()) {
            if (rs2.next()) {
                out.println("Sample row: " + rs2.getString("username") + " (" + rs2.getString("first_name") + " " + rs2.getString("last_name") + ")<br>");
            } else {
                out.println("users table is empty.<br>");
            }
        }
    } catch (SQLException se) {
        out.println("SQL error: " + se.getMessage());
        out.println("SQLState: " + se.getSQLState() + " ErrorCode: " + se.getErrorCode());
    }
%>
</body>
</html>
