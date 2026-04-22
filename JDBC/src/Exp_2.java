import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Scanner;
public class Exp_2 {
    public static void main(String[] args) throws SQLException,Exception   {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/studentDB";
        String user = "root";
        String password = "";
        DriverManager.getConnection(url, user, password);
        Connection con = DriverManager.getConnection(url, user, password);
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter firstname");
        String firstName = sc.nextLine();
        System.out.println("Enter surname");
        String surname = sc.nextLine();
        System.out.println("Enter email");
        String email = sc.nextLine();
        String query="insert into student values(?,?,?)";
        PreparedStatement pt = con.prepareStatement(query);
        pt.setString(1, firstName);
        pt.setString(2, surname);
        pt.setString(3, email);
        int r=pt.executeUpdate(); // it returns number of rows affected
        if(r>0){
            System.out.println("data inserted");
        }
        else{
            System.out.println("data not inserted");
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
