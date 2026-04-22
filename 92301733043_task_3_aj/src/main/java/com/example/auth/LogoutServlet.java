package com.example.auth;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s != null) s.invalidate();

        // remove cookie by setting max age 0
        Cookie toDelete = new Cookie("user", "");
        toDelete.setMaxAge(0);
        toDelete.setPath(req.getContextPath().isEmpty() ? "/" : req.getContextPath());
        resp.addCookie(toDelete);

        // redirect back to login page
        resp.sendRedirect(req.getContextPath() + "/login.jsp");
    }
}
