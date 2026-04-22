package org.example.billing.controller;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "LogoutServlet", urlPatterns = {"/logout"})
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if (req.getSession(false) != null) {
            req.getSession().invalidate();
        }
        // Remove remember cookie
        Cookie ck = new Cookie("rememberUser", "");
        ck.setMaxAge(0);
        ck.setPath(req.getContextPath());
        resp.addCookie(ck);
        resp.sendRedirect(req.getContextPath() + "/login");
    }
}
