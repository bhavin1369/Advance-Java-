import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement; // get connection method
import java.sql.ResultSet; // retrive any data from database
public class insertUpdate {
    public static void main(String[] args) throws SQLException,Exception  {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/productdb";
        String user = "root";
        String password = "";
        DriverManager.getConnection(url, user, password); // method of driver manger class to get connection
        Connection con = DriverManager.getConnection(url, user, password);
        String query="insert into product values(101,'Mobile',10000,25)";
        Statement st = con.createStatement();
            int r=st.executeUpdate(query); // it returns number of rows affected
            if(r>0){
                System.out.println("data inserted");
            }
            else{
                System.out.println("data not inserted");
            }
        con.close();
    }
}
