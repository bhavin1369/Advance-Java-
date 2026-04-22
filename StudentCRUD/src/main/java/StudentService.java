import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class StudentService {

    private static final String URL = "jdbc:mysql://localhost:3306/studentdb";
    private static final String USERNAME = "jc";
    private static final String PASSWORD = "Jc@25302022";

    public boolean addStudent(Student student) {

        String sql = "INSERT INTO student_tbl_aj(name, address) VALUES (?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(URL, USERNAME, PASSWORD);
                 PreparedStatement pstmt = con.prepareStatement(sql)) {

                pstmt.setString(1, student.getName());
                pstmt.setString(2, student.getAddress());

                int rows = pstmt.executeUpdate();

                System.out.println("Rows inserted: " + rows);

                return rows > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}