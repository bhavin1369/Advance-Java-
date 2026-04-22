import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Scanner;

public class search {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/studentDB";
        String user = "root";
        String password = "";
        Connection con = DriverManager.getConnection(url, user, password);
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter starting letter:");
        String letter = sc.nextLine();
        String query = "select * from student where firstname like ?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, letter + "%");
        ResultSet rs = ps.executeQuery();
        boolean found = false;
        while (rs.next()) {
            found = true;
            System.out.println(rs.getString("firstname") + " " + rs.getString("surname") + " " + rs.getString("email"));
        }
        if (!found) {
            System.out.println("No matching records found");
        }
        con.close();
    }
}