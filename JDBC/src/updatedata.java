import java.net.StandardSocketOptions;
import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Scanner;

public class updatedata {
    public static void main(String[] args) throws SQLException, Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/studentDB";
        String user = "root";
        String password = "";
        DriverManager.getConnection(url, user, password);
        Connection con = DriverManager.getConnection(url, user, password);
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter the first name of user that need to change");
        String frame=sc.nextLine();
        System.out.println("Enter new email-id");
        String updated_email=sc.nextLine();

        String Query="update student set email=? where firstname=?";
        PreparedStatement ps = con.prepareStatement(Query);
        ps.setString(1, updated_email);
        ps.setString(2, frame);
        int r=ps.executeUpdate();
        if(r>0) {
            System.out.println("data updated");
        }
        else{
            System.out.println("data not updated");
        }
        String query1="select * from student";
        Statement st = con.createStatement();
        ResultSet rs=st.executeQuery(query1); // it returns number of rows affected
        while(rs.next()){
            System.out.println(rs.getString("firstname")+" "+rs.getString("surname")+" "+rs.getString("email"));
        }
        con.close();
    }
}