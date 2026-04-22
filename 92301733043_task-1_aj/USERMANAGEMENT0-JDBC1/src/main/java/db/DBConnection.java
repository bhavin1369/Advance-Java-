package db;

import java.sql.*;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/user_management",
                    "jc",
                    "Jc@25302022"
            );
        } catch(Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}