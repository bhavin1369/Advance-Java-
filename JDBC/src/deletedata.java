import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Scanner;

public class deletedata {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/studentDB";
        String user = "root";
        String password = "";
        Connection con = DriverManager.getConnection(url, user, password);
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter firstname to delete:");
        String firstname = sc.nextLine();
        System.out.println("Enter email to delete:");
        String email = sc.nextLine();
        String query = "delete  from student where firstname=? and email=?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, firstname);
        ps.setString(2, email);
        int r = ps.executeUpdate();
        if (r > 0) {
            System.out.println("Data deleted successfully");
        } else {
            System.out.println("No matching record found");
        }
        String query1="select * from student";
        Statement st = con.createStatement();
        ResultSet rs=st.executeQuery(query1); // it returns number of rows affected
        System.out.println("Remaining records in the student table:");
        while(rs.next()){
            System.out.println(rs.getString("firstname")+" "+rs.getString("surname")+" "+rs.getString("email"));
        }
        con.close();
    }
}