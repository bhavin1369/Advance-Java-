import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement; // get connection method
import java.sql.ResultSet; // retrive any data from database
public class Fetch {
    public static void main(String[] args) throws SQLException,Exception  {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/productdb";
        String user = "root";
        String password = "";
        DriverManager.getConnection(url, user, password); // method of driver manger class to get connection
        Connection con = DriverManager.getConnection(url, user, password);
        String query="select * from product";
        Statement st = con.createStatement();
            ResultSet rs=st.executeQuery(query); // it returns number of rows affected
            while(rs.next()){
                System.out.println(rs.getInt("ID")+" "+rs.getString("pname")+" "+rs.getInt("price")+" "+rs.getInt("qty"));
            }
        con.close();
    }
}
