package org.example.billing.controller;

import org.example.billing.dao.UserDAO;
import org.example.billing.model.User;
import org.example.billing.util.DBConnection;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
        rd.forward(req, resp);
    }

    private boolean isBcryptHash(String s) {
        return s != null && (s.startsWith("$2a$") || s.startsWith("$2b$") || s.startsWith("$2y$"));
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String remember = req.getParameter("remember");

        // Diagnostic: test DB connection
        try (Connection testConn = DBConnection.getConnection()) {
            getServletContext().log("DB connection OK (login attempt for user='" + username + "')");
        } catch (SQLException e) {
            getServletContext().log("DB connection failed: " + e.getMessage(), e);
            req.setAttribute("error", "Database connection failed: " + e.getMessage());
            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.forward(req, resp);
            return;
        }

        User u = userDAO.findByUsername(username);
        if (u == null) {
            getServletContext().log("Login failed: user not found for username='" + username + "'");
            req.setAttribute("error", "User not found");
            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.forward(req, resp);
            return;
        }

        String stored = u.getPassword();
        getServletContext().log("Login attempt: username='" + username + "', storedPasswordLength=" + (stored == null ? 0 : stored.length()));

        boolean ok = false;
        if (stored != null) {
            if (isBcryptHash(stored)) {
                // jBCrypt not available on classpath (build may have failed). Log helpful message and fall back to deny.
                getServletContext().log("Stored password for user='" + username + "' appears to be a bcrypt hash, but bcrypt verification is not available. "
                        + "Either install jBCrypt and rebuild, or replace the DB password with a plain-text value for testing.");
                ok = false; // cannot verify bcrypt without library
            } else {
                // fallback to plain text compare for development
                ok = stored.equals(password);
            }
        }

        if (ok) {
            HttpSession session = req.getSession(true);
            session.setAttribute("user", u);
            if ("on".equalsIgnoreCase(remember)) {
                Cookie ck = new Cookie("rememberUser", username);
                ck.setMaxAge(7 * 24 * 60 * 60);
                ck.setPath(req.getContextPath());
                resp.addCookie(ck);
            }
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        } else {
            getServletContext().log("Login failed: invalid password for username='" + username + "'");
            req.setAttribute("error", "Invalid username or password");
            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.forward(req, resp);
        }
    }
}
