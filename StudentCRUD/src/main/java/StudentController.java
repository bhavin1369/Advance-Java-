import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/Student")
public class StudentController extends HttpServlet {

    private StudentService studentService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        studentService = new StudentService();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("txtStuName");
        String address = req.getParameter("txtStuAddress");

        Student stu = new Student(0, name, address);

        boolean inserted = studentService.addStudent(stu);

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        if (inserted) {
            out.println("<h3 style='color:green;'>Student Added Successfully!</h3>");
        } else {
            out.println("<h3 style='color:red;'>Failed to Add Student</h3>");
        }
    }
}