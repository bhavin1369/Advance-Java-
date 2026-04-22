import javax.servlet.http.HttpSessionListener;
import javax.servlet.http.HttpSessionEvent;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * SessionCounterListener is a HttpSessionListener implementation that tracks
 * the total number of active sessions and maintains a counter.
 */
public class SessionCounterListener implements HttpSessionListener {
    
    // Atomic Counter to track active sessions (thread-safe)
    private static AtomicInteger activeSessions = new AtomicInteger(0);
    // Counter to track total sessions created
    private static AtomicInteger totalSessions = new AtomicInteger(0);
    
    /**
     * Called when a new session is created
     */
    @Override
    public void sessionCreated(HttpSessionEvent event) {
        activeSessions.incrementAndGet();
        totalSessions.incrementAndGet();
        
        // Store counters in ServletContext for access by servlets
        event.getSession().getServletContext().setAttribute("activeSessions", activeSessions.get());
        event.getSession().getServletContext().setAttribute("totalSessions", totalSessions.get());
        
        System.out.println("Session Created. SessionID: " + event.getSession().getId());
        System.out.println("Active Sessions: " + activeSessions.get());
        System.out.println("Total Sessions Created: " + totalSessions.get());
    }
    
    /**
     * Called when a session is invalidated/destroyed
     */
    @Override
    public void sessionDestroyed(HttpSessionEvent event) {
        activeSessions.decrementAndGet();
        
        // Update counters in ServletContext
        event.getSession().getServletContext().setAttribute("activeSessions", activeSessions.get());
        event.getSession().getServletContext().setAttribute("totalSessions", totalSessions.get());
        
        System.out.println("Session Destroyed. SessionID: " + event.getSession().getId());
        System.out.println("Active Sessions: " + activeSessions.get());
        System.out.println("Total Sessions Created: " + totalSessions.get());
    }
    
    /**
     * Get the count of active sessions
     */
    public static int getActiveSessionCount() {
        return activeSessions.get();
    }
    
    /**
     * Get the total sessions created
     */
    public static int getTotalSessionCount() {
        return totalSessions.get();
    }
}
