package filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

@WebFilter("/*")
public class AuthFilter implements Filter {
    public void init(FilterConfig fConfig) throws ServletException {}
    public void destroy() {}

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String path = httpRequest.getServletPath();
        
        // Exclude login page and resources from filter
        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);
        boolean isLoginRequest = path.equals("/login") || path.equals("/jsp/login.jsp");
        boolean isResourceRequest = path.startsWith("/css") || path.startsWith("/js");

        if (isLoggedIn || isLoginRequest || isResourceRequest) {
            chain.doFilter(request, response);
        } else {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
        }
    }
}
