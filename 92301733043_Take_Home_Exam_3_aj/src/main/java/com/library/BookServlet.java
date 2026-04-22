package com.library;

import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.sql.*;

@WebServlet("/addBook")
public class BookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
            Connection con = DBConnection.getConnection();
        try {

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO books(title,author,category,quantity) VALUES (?,?,?,?)"
            );

            ps.setString(1, req.getParameter("title"));
            ps.setString(2, req.getParameter("author"));
            ps.setString(3, req.getParameter("category"));
            ps.setInt(4, Integer.parseInt(req.getParameter("quantity")));

            ps.executeUpdate();

            res.sendRedirect("books.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}