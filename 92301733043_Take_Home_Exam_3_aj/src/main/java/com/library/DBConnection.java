package com.library;

import java.sql.*;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/studentdb",
                    "root",
                    ""
            );
        } catch (Exception e) {
            e.printStackTrace();
        }
        if (con == null) {
            System.out.println("Connection failed!");
        } else {
            System.out.println("Connection successful!");
        }
        return con;
    }
}