package com.example.auth;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        Optional<User> uOpt = authService.authenticate(username, password);
        if (uOpt.isPresent()) {
            User user = uOpt.get();
            // update last access and retrieve previous value
            java.sql.Timestamp previous = user.getLastAccessTime();
            authService.updateLastAccess(user);

            HttpSession session = req.getSession(true);
            session.setAttribute("user", user);
            session.setAttribute("lastAccessPrevious", previous);
            resp.sendRedirect(req.getContextPath() + "/home.jsp");
        } else {
            req.setAttribute("error", "Invalid username or password");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }
}
