package com.library;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.PrintWriter;
import java.util.List;
import com.google.gson.Gson;

/**
 * SearchServlet - Handles book and user search requests
 * NOW USING HIBERNATE ORM instead of JDBC for data access
 * Returns JSON results for AJAX calls
 */
@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) {
        res.setContentType("application/json;charset=UTF-8");
        String type = req.getParameter("type"); // "books" or "users"
        String query = req.getParameter("q");

        try {
            PrintWriter out = res.getWriter();

            if ("books".equals(type) && query != null && !query.trim().isEmpty()) {
                // Use Hibernate DAO to search books
                List<Book> books = BookDAO.searchBooksByTitle(query);

                // Convert to JSON
                StringBuilder json = new StringBuilder("[");
                boolean first = true;
                for (Book book : books) {
                    if (!first) json.append(",");
                    json.append("{");
                    json.append("\"id\":").append(book.getBookId()).append(",");
                    json.append("\"title\":\"").append(escapeJson(book.getTitle())).append("\",");
                    json.append("\"author\":\"").append(escapeJson(book.getAuthor())).append("\",");
                    json.append("\"category\":\"").append(escapeJson(book.getCategory())).append("\",");
                    json.append("\"quantity\":").append(book.getQuantity());
                    json.append("}");
                    first = false;
                }
                json.append("]");
                out.print(json.toString());

            } else if ("users".equals(type) && query != null && !query.trim().isEmpty()) {
                // Use Hibernate DAO to search users
                List<User> users = UserDAO.searchUsersByNameOrEmail(query);

                // Convert to JSON
                StringBuilder json = new StringBuilder("[");
                boolean first = true;
                for (User user : users) {
                    if (!first) json.append(",");
                    json.append("{");
                    json.append("\"id\":").append(user.getUserId()).append(",");
                    json.append("\"name\":\"").append(escapeJson(user.getName())).append("\",");
                    json.append("\"email\":\"").append(escapeJson(user.getEmail())).append("\",");
                    json.append("\"role\":\"").append(escapeJson(user.getRole())).append("\"");
                    json.append("}");
                    first = false;
                }
                json.append("]");
                out.print(json.toString());
            } else {
                out.print("[]");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * Escape JSON special characters
     */
    private String escapeJson(String text) {
        if (text == null) return "";
        return text.replace("\"", "\\\"")
                   .replace("\\", "\\\\")
                   .replace("\n", "\\n")
                   .replace("\r", "\\r")
                   .replace("\t", "\\t");
    }
}
