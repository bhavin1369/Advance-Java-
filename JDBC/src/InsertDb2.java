import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Scanner;
import java.sql.PreparedStatement;
import java.sql.Statement; // get connection method
import java.sql.ResultSet;
public class InsertDb2 {
    public static void main(String[] args) throws SQLException,Exception  {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/productdb";
        String user = "root";
        String password = "";
        DriverManager.getConnection(url, user, password); // method of driver manger class to get connection
        Connection con = DriverManager.getConnection(url, user, password);
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter ID");
        int id = sc.nextInt();
        System.out.println("Enter Product Name");
        String pname = sc.next();
        System.out.println("Enter Price");
        int price = sc.nextInt();
        System.out.println("Enter Quantity");
        int qty = sc.nextInt();
//        String query="insert into product values("+id+",'"+pname+"',"+price+","+qty+")";
        String query="insert into product values(?,?,?,?)";
        PreparedStatement pt = con.prepareStatement(query);
        pt.setInt(1, id);
        pt.setString(2, pname);
        pt.setInt(3, price);
        pt.setInt(4, qty);;
        int r=pt.executeUpdate(query); // it returns number of rows affected
        if(r>0){
            System.out.println("data inserted");
        }
        else{
            System.out.println("data not inserted");
        }
        con.close();
    }
}
