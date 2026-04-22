package com.library;

import javax.servlet.http.*;
import javax.servlet.annotation.*;

/**
 * BookServlet - Handles book addition
 * NOW USING HIBERNATE ORM instead of JDBC for data access
 */
@WebServlet("/addBook")
public class BookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            // Get parameters
            String title = req.getParameter("title");
            String author = req.getParameter("author");
            String category = req.getParameter("category");
            int quantity = Integer.parseInt(req.getParameter("quantity"));

            // Create Book entity (not BookBean - now using Hibernate entity)
            Book book = new Book(title, author, category, quantity);

            // Use Hibernate DAO instead of JDBC
            if (BookDAO.addBook(book)) {
                System.out.println("[BookServlet] Book added successfully");
                res.sendRedirect("viewBooks.jsp");
            } else {
                System.out.println("[BookServlet] Failed to add book");
                res.sendRedirect("addBook.jsp?error=Failed to add book");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("addBook.jsp?error=Error adding book");
        }
    }
}