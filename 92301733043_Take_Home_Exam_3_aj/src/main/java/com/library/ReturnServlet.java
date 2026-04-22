package com.library;

import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.sql.*;

@WebServlet("/returnBook")
public class ReturnServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            Connection con = DBConnection.getConnection();

            int issueId = Integer.parseInt(req.getParameter("issue_id"));

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE issue SET return_date=CURDATE(), " +
                            "fine = CASE WHEN DATEDIFF(CURDATE(), issue_date)>7 " +
                            "THEN (DATEDIFF(CURDATE(), issue_date)-7)*5 ELSE 0 END " +
                            "WHERE issue_id=?"
            );
            ps.setInt(1, issueId);
            ps.executeUpdate();

            res.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}