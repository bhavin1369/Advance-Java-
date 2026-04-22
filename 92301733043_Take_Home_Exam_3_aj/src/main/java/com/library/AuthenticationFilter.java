package com.library;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * Authentication Filter that checks if user is logged in before accessing management pages
 * Implements javax.servlet.Filter interface
 */
@WebFilter(urlPatterns = {"/viewBooks.jsp", "/addBook.jsp", "/users.jsp", "/dashboard.jsp"})
public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("AuthenticationFilter initialized");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        // Get session from request
        HttpSession session = httpRequest.getSession(false);

        // Check if user is logged in (session exists and contains user attribute)
        if (session != null && session.getAttribute("loggedInUser") != null) {
            // User is logged in, proceed to next resource
            chain.doFilter(request, response);
        } else {
            // User is not logged in, redirect to login page
            System.out.println("User not authenticated. Redirecting to login...");
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp?message=Please login first");
        }
    }

    @Override
    public void destroy() {
        System.out.println("AuthenticationFilter destroyed");
    }
}
