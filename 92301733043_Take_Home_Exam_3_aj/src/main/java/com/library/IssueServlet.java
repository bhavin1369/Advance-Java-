package com.library;

import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.sql.*;

@WebServlet("/issueBook")
public class IssueServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            Connection con = DBConnection.getConnection();

            int userId = Integer.parseInt(req.getParameter("user_id"));
            int bookId = Integer.parseInt(req.getParameter("book_id"));

            // Insert issue
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO issue(user_id, book_id, issue_date) VALUES (?,?,CURDATE())"
            );
            ps.setInt(1, userId);
            ps.setInt(2, bookId);
            ps.executeUpdate();

            // Reduce quantity
            PreparedStatement ps2 = con.prepareStatement(
                    "UPDATE books SET quantity = quantity - 1 WHERE book_id=?"
            );
            ps2.setInt(1, bookId);
            ps2.executeUpdate();

            res.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}