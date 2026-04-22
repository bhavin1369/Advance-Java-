package com.library;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.sql.*;
import java.io.PrintWriter;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) {
        res.setContentType("application/json;charset=UTF-8");
        String type = req.getParameter("type"); // "books" or "users"
        String query = req.getParameter("q");

        try {
            PrintWriter out = res.getWriter();
            Connection con = DBConnection.getConnection();

            if ("books".equals(type) && query != null) {
                String sql = "SELECT * FROM books WHERE title LIKE ? OR author LIKE ? OR category LIKE ?";
                PreparedStatement ps = con.prepareStatement(sql);
                String searchPattern = "%" + query + "%";
                ps.setString(1, searchPattern);
                ps.setString(2, searchPattern);
                ps.setString(3, searchPattern);

                ResultSet rs = ps.executeQuery();
                out.print("[");
                boolean first = true;
                while (rs.next()) {
                    if (!first) out.print(",");
                    out.print("{");
                    out.print("\"id\":" + rs.getInt("book_id") + ",");
                    out.print("\"title\":\"" + rs.getString("title").replace("\"", "\\\"") + "\",");
                    out.print("\"author\":\"" + rs.getString("author").replace("\"", "\\\"") + "\",");
                    out.print("\"category\":\"" + rs.getString("category").replace("\"", "\\\"") + "\",");
                    out.print("\"quantity\":" + rs.getInt("quantity"));
                    out.print("}");
                    first = false;
                }
                out.print("]");
            } else if ("users".equals(type) && query != null) {
                String sql = "SELECT * FROM users WHERE name LIKE ? OR email LIKE ?";
                PreparedStatement ps = con.prepareStatement(sql);
                String searchPattern = "%" + query + "%";
                ps.setString(1, searchPattern);
                ps.setString(2, searchPattern);

                ResultSet rs = ps.executeQuery();
                out.print("[");
                boolean first = true;
                while (rs.next()) {
                    if (!first) out.print(",");
                    out.print("{");
                    out.print("\"id\":" + rs.getInt("user_id") + ",");
                    out.print("\"name\":\"" + rs.getString("name").replace("\"", "\\\"") + "\",");
                    out.print("\"email\":\"" + rs.getString("email").replace("\"", "\\\"") + "\",");
                    out.print("\"role\":\"" + rs.getString("role").replace("\"", "\\\"") + "\"");
                    out.print("}");
                    first = false;
                }
                out.print("]");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
