package com.library;

import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.time.LocalDate;

/**
 * IssueServlet - Handles book issuance to users
 * NOW USING HIBERNATE ORM instead of JDBC for data access
 */
@WebServlet("/issueBook")
public class IssueServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            int userId = Integer.parseInt(req.getParameter("user_id"));
            int bookId = Integer.parseInt(req.getParameter("book_id"));

            // Fetch user and book using Hibernate DAO
            User user = UserDAO.getUserById(userId);
            Book book = BookDAO.getBookById(bookId);

            if (user != null && book != null && book.getQuantity() > 0) {
                // Create issue entity
                Issue issue = new Issue(user, book, LocalDate.now());

                // Issue book using Hibernate DAO
                if (IssueDAO.issueBook(issue)) {
                    // Update book quantity
                    book.setQuantity(book.getQuantity() - 1);
                    BookDAO.updateBook(book);

                    System.out.println("[IssueServlet] Book issued successfully");
                    res.sendRedirect("dashboard.jsp");
                } else {
                    res.sendRedirect("dashboard.jsp?error=Failed to issue book");
                }
            } else {
                res.sendRedirect("dashboard.jsp?error=Invalid user or book");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("dashboard.jsp?error=Error issuing book");
        }
    }
}