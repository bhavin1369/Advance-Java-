package org.example.billing.controller;

import org.example.billing.dao.UserDAO;
import org.example.billing.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

// DEV ONLY: Debug servlet to inspect stored user data. Remove before production.
@WebServlet(name = "DebugUserServlet", urlPatterns = {"/debug/user"})
public class DebugUserServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        resp.setContentType("text/plain;charset=UTF-8");
        if (username == null || username.trim().isEmpty()) {
            resp.getWriter().println("Usage: /debug/user?username=admin");
            return;
        }
        User u = userDAO.findByUsername(username);
        if (u == null) {
            resp.getWriter().println("User not found: " + username);
            return;
        }
        resp.getWriter().println("username=" + u.getUsername());
        String pwd = u.getPassword();
        resp.getWriter().println("storedPasswordLength=" + (pwd == null ? 0 : pwd.length()));
        resp.getWriter().println("storedPasswordValue=[" + (pwd == null ? "" : pwd) + "]");
    }
}
