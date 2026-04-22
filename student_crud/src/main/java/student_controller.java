import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/Student")
public class student_controller extends HttpServlet {
    student_service student_service;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        student_service = new student_service();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("txtstudents");
        String address = req.getParameter("txtstuaddress");
        Student stu = new Student(0, name, address);
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        try {
            student_service.addstudent(stu);
            out.println("<html><body>");
            out.println("<h3>Student '" + name + "' added successfully!</h3>");
            out.println("<a href='index.jsp'>Add another student</a>");
            out.println("</body></html>");
        } catch (Exception e) {
            out.println("<html><body>");
            out.println("<h3>Error adding student: " + e.getMessage() + "</h3>");
            out.println("<a href='index.jsp'>Go back</a>");
            out.println("</body></html>");
        }
    }
}


