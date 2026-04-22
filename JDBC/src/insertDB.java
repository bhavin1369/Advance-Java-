import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

public class insertDB {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/productdb";
        String user = "root";
        String password = "";
        DriverManager.getConnection(url, user, password);
        Connection con = DriverManager.getConnection(url, user, password);
        String query="create table producat(Id int,pname varchar(30),price int)";
        Statement st = con.createStatement();
        if(st.execute(query))
        {
            System.out.println("table created");
        }
        else{
            System.out.println("table not created");
        }
        con.close();
    }
}