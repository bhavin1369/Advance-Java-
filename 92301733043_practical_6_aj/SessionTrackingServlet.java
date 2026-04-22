import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;

/**
 * SessionTrackingServlet is a servlet that displays session tracking information
 * and session counter statistics using SessionListener.
 */
public class SessionTrackingServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html; charset=UTF-8");
        
        // Get or create session
        HttpSession session = request.getSession(true);
        
        // Get session information
        String sessionId = session.getId();
        long creationTime = session.getCreationTime();
        long lastAccessedTime = session.getLastAccessedTime();
        int maxInactiveInterval = session.getMaxInactiveInterval();
        
        // Get session counter from ServletContext
        Integer activeSessions = (Integer) request.getServletContext().getAttribute("activeSessions");
        Integer totalSessions = (Integer) request.getServletContext().getAttribute("totalSessions");
        
        // Initialize if null
        if (activeSessions == null) activeSessions = 0;
        if (totalSessions == null) totalSessions = 0;
        
        // Get visit count for this specific session
        Integer visitCount = (Integer) session.getAttribute("visitCount");
        if (visitCount == null) {
            visitCount = 1;
        } else {
            visitCount++;
        }
        session.setAttribute("visitCount", visitCount);
        
        // Get user name if available
        String userName = (String) session.getAttribute("userName");
        if (userName == null) {
            userName = "Guest";
        }
        
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Session Tracking and Counter</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }");
        out.println(".container { max-width: 800px; margin: 0 auto; background-color: white; padding: 20px; border-radius: 5px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }");
        out.println(".session-info { background-color: #e3f2fd; padding: 15px; border-left: 4px solid #2196F3; margin: 10px 0; }");
        out.println(".counter-info { background-color: #f3e5f5; padding: 15px; border-left: 4px solid #9c27b0; margin: 10px 0; }");
        out.println(".form-group { margin: 15px 0; }");
        out.println("label { font-weight: bold; display: block; margin-bottom: 5px; }");
        out.println("input { padding: 8px; width: 100%; border: 1px solid #ddd; border-radius: 3px; }");
        out.println("button { background-color: #2196F3; color: white; padding: 10px 20px; border: none; border-radius: 3px; cursor: pointer; }");
        out.println("button:hover { background-color: #0b7dda; }");
        out.println(".info-row { margin: 10px 0; padding: 8px 0; border-bottom: 1px solid #eee; }");
        out.println(".info-row strong { display: inline-block; width: 200px; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        
        out.println("<div class='container'>");
        out.println("<h1>Session Tracking and Counter Demo</h1>");
        out.println("<hr/>");
        
        // Session Counter Information
        out.println("<div class='counter-info'>");
        out.println("<h2>Session Counter Statistics</h2>");
        out.println("<div class='info-row'>");
        out.println("<strong>Total Sessions Created:</strong> " + totalSessions);
        out.println("</div>");
        out.println("<div class='info-row'>");
        out.println("<strong>Currently Active Sessions:</strong> " + activeSessions);
        out.println("</div>");
        out.println("</div>");
        
        // Current Session Information
        out.println("<div class='session-info'>");
        out.println("<h2>Current Session Information</h2>");
        out.println("<div class='info-row'>");
        out.println("<strong>Session ID:</strong> " + sessionId);
        out.println("</div>");
        out.println("<div class='info-row'>");
        out.println("<strong>Current User:</strong> " + userName);
        out.println("</div>");
        out.println("<div class='info-row'>");
        out.println("<strong>Session Creation Time:</strong> " + new Date(creationTime));
        out.println("</div>");
        out.println("<div class='info-row'>");
        out.println("<strong>Last Accessed Time:</strong> " + new Date(lastAccessedTime));
        out.println("</div>");
        out.println("<div class='info-row'>");
        out.println("<strong>Max Inactive Interval (seconds):</strong> " + maxInactiveInterval);
        out.println("</div>");
        out.println("<div class='info-row'>");
        out.println("<strong>Page Visit Count (this session):</strong> " + visitCount);
        out.println("</div>");
        out.println("</div>");
        
        // Form to set user name
        out.println("<h2>Set User Name</h2>");
        out.println("<form method='POST' action='SessionTrackingServlet'>");
        out.println("<div class='form-group'>");
        out.println("<label for='username'>Enter Your Name:</label>");
        out.println("<input type='text' id='username' name='username' placeholder='Enter your name' value='" + userName + "' />");
        out.println("</div>");
        out.println("<button type='submit'>Set Name</button>");
        out.println("</form>");
        
        // Refresh and Logout buttons
        out.println("<div style='margin-top: 20px;'>");
        out.println("<form method='GET' action='SessionTrackingServlet' style='display:inline;'>");
        out.println("<button type='submit'>Refresh</button>");
        out.println("</form>");
        out.println("<form method='POST' action='SessionTrackingServlet' style='display:inline;'>");
        out.println("<input type='hidden' name='logout' value='true' />");
        out.println("<button type='submit'>Logout</button>");
        out.println("</form>");
        out.println("</div>");
        
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");
        out.close();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check for logout
        String logout = request.getParameter("logout");
        if (logout != null && logout.equals("true")) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect("SessionTrackingServlet");
            return;
        }
        
        // Set user name
        String username = request.getParameter("username");
        if (username != null && !username.isEmpty()) {
            HttpSession session = request.getSession();
            session.setAttribute("userName", username);
        }
        
        doGet(request, response);
    }
}
