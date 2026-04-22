package com.library;

import javax.servlet.http.*;
import javax.servlet.annotation.*;

/**
 * UserServlet - Handles user registration and management
 * NOW USING HIBERNATE ORM instead of JDBC for data access
 */
@WebServlet("/addUser")
public class UserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            // Get parameters
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String role = req.getParameter("role");

            // Create User entity (not UserBean - now using Hibernate entity)
            User user = new User(name, email, password, role);

            // Use Hibernate DAO instead of JDBC
            if (UserDAO.addUser(user)) {
                System.out.println("[UserServlet] User added successfully");
                res.sendRedirect("users.jsp");
            } else {
                System.out.println("[UserServlet] Failed to add user");
                res.sendRedirect("users.jsp?error=Failed to add user");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("users.jsp?error=Error adding user");
        }
    }
}