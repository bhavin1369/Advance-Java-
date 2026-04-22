package sem6;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class SearchResult extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String dob = request.getParameter("dob");

        List<ResultSet> results = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/studentdb",
                    "root",
                    ""
            );

            String query = "SELECT * FROM user WHERE dob = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, dob);

            ResultSet rs = ps.executeQuery();

            // Store ResultSet (simple approach for demo)
            results.add(rs);

            request.setAttribute("results", results);

            RequestDispatcher rd = request.getRequestDispatcher("search.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}