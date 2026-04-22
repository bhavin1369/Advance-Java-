package com.library;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

/**
 * LoginServlet - Handles user login and creates session
 * NOW USING HIBERNATE ORM instead of JDBC for data access
 * Validates user credentials using UserDAO and creates HTTP session
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, java.io.IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Use Hibernate DAO instead of JDBC
            User user = UserDAO.authenticate(email, password);

            if (user != null) {
                // User found - create UserBean for backward compatibility and store in session
                UserBean userBean = new UserBean();
                userBean.setUserId(user.getUserId());
                userBean.setName(user.getName());
                userBean.setEmail(user.getEmail());
                userBean.setRole(user.getRole());

                // Create session and store user
                HttpSession session = request.getSession(true);
                session.setAttribute("loggedInUser", userBean);
                session.setMaxInactiveInterval(30 * 60); // 30 minutes timeout

                System.out.println("[LoginServlet] User logged in: " + user.getEmail());

                // Redirect to dashboard
                response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            } else {
                // User not found - redirect back to login with error message
                response.sendRedirect(request.getContextPath() + "/login.jsp?error=Invalid email or password");
            }


        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=Login failed");
        }
    }
}
