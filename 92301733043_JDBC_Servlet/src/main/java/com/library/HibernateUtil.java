package com.library;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;
import org.hibernate.service.ServiceRegistry;

/**
 * HibernateUtil - Utility class for Hibernate SessionFactory management
 * Implements Singleton pattern to ensure single SessionFactory instance
 *
 * This class is responsible for:
 * 1. Loading Hibernate configuration
 * 2. Creating SessionFactory
 * 3. Providing Session objects for database operations
 * 4. Proper resource cleanup
 *
 * Benefits of this approach:
 * - SessionFactory is thread-safe and expensive to create (should be created once)
 * - Centralizes Hibernate configuration management
 * - Simplifies Session acquisition and cleanup
 */
public class HibernateUtil {

    private static SessionFactory sessionFactory;

    /**
     * Static block to initialize SessionFactory
     * Executed when the class is first loaded
     */
    static {
        try {
            // Create Configuration object and load from hibernate.cfg.xml
            Configuration configuration = new Configuration();
            configuration.configure("hibernate.cfg.xml");

            // Build ServiceRegistry
            ServiceRegistry serviceRegistry = new StandardServiceRegistryBuilder()
                    .applySettings(configuration.getProperties())
                    .build();

            // Create SessionFactory
            sessionFactory = configuration.buildSessionFactory(serviceRegistry);

            System.out.println("[HibernateUtil] SessionFactory initialized successfully!");

        } catch (Throwable ex) {
            System.err.println("[HibernateUtil] Error initializing Hibernate: " + ex.getMessage());
            ex.printStackTrace();
            throw new ExceptionInInitializerError(ex);
        }
    }

    /**
     * Get current Session (thread-bound)
     * Uses the CurrentSessionContext configured in hibernate.cfg.xml
     *
     * @return current Session
     */
    public static Session getCurrentSession() {
        return sessionFactory.getCurrentSession();
    }

    /**
     * Open a new Session (not bound to thread)
     * Use this when you need a new session independent of thread-local context
     *
     * @return new Session
     */
    public static Session openSession() {
        return sessionFactory.openSession();
    }

    /**
     * Get SessionFactory instance
     *
     * @return SessionFactory
     */
    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    /**
     * Close SessionFactory and cleanup resources
     * Should be called during application shutdown
     */
    public static void shutdown() {
        if (sessionFactory != null) {
            sessionFactory.close();
            System.out.println("[HibernateUtil] SessionFactory closed.");
        }
    }
}
