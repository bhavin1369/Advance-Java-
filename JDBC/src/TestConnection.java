import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

public class TestConnection {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/productdb";
        String user = "root";
        String password = "";
        DriverManager.getConnection(url, user, password );
        Connection con = DriverManager.getConnection(url, user, password);
        if  (con != null) {
            System.out.println("Connected to the database");

        }
        else{
            System.out.println("Connection Failed");

        }
        con.close();
    }

}
