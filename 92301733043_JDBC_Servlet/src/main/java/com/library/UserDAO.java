package com.library;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

/**
 * UserDAO - Data Access Object for User Entity using Hibernate ORM
 * Implements CRUD operations for User management
 */
public class UserDAO {

    // CREATE: Add a new user
    public static boolean addUser(User user) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            session.save(user);
            transaction.commit();
            System.out.println("[UserDAO] User added: " + user.getEmail());
            return true;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[UserDAO] Error adding user: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // READ: Get all users
    public static List<User> getAllUsers() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM User ORDER BY userId DESC";
            Query<User> query = session.createQuery(hql, User.class);
            return query.getResultList();
        } catch (Exception e) {
            System.err.println("[UserDAO] Error retrieving all users: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // READ: Get user by ID
    public static User getUserById(int userId) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            return session.get(User.class, userId);
        } catch (Exception e) {
            System.err.println("[UserDAO] Error retrieving user: " + e.getMessage());
            return null;
        } finally {
            if (session != null) session.close();
        }
    }

    // AUTHENTICATE: Validate user credentials
    public static User authenticate(String email, String password) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM User WHERE email = :email AND password = :password";
            Query<User> query = session.createQuery(hql, User.class);
            query.setParameter("email", email);
            query.setParameter("password", password);

            List<User> users = query.getResultList();
            if (!users.isEmpty()) {
                System.out.println("[UserDAO] User authenticated: " + email);
                return users.get(0);
            }
            return null;
        } catch (Exception e) {
            System.err.println("[UserDAO] Error authenticating user: " + e.getMessage());
            return null;
        } finally {
            if (session != null) session.close();
        }
    }

    // SEARCH: Find user by email
    public static User getUserByEmail(String email) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM User WHERE email = :email";
            Query<User> query = session.createQuery(hql, User.class);
            query.setParameter("email", email);

            List<User> users = query.getResultList();
            return users.isEmpty() ? null : users.get(0);
        } catch (Exception e) {
            System.err.println("[UserDAO] Error finding user by email: " + e.getMessage());
            return null;
        } finally {
            if (session != null) session.close();
        }
    }

    // SEARCH: Find users by name or email
    public static List<User> searchUsersByNameOrEmail(String query) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM User WHERE LOWER(name) LIKE LOWER(CONCAT('%', :query, '%')) " +
                        "OR LOWER(email) LIKE LOWER(CONCAT('%', :query, '%')) " +
                        "ORDER BY name";
            Query<User> q = session.createQuery(hql, User.class);
            q.setParameter("query", query);
            return q.getResultList();
        } catch (Exception e) {
            System.err.println("[UserDAO] Error searching users: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // UPDATE: Modify an existing user
    public static boolean updateUser(User user) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            session.update(user);
            transaction.commit();
            System.out.println("[UserDAO] User updated: " + user.getEmail());
            return true;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[UserDAO] Error updating user: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // DELETE: Remove a user
    public static boolean deleteUser(int userId) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();

            User user = session.get(User.class, userId);
            if (user != null) {
                session.delete(user);
                transaction.commit();
                System.out.println("[UserDAO] User deleted: ID " + userId);
                return true;
            }
            transaction.rollback();
            return false;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[UserDAO] Error deleting user: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // Get total count of users
    public static long getUserCount() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "SELECT COUNT(*) FROM User";
            Query<Long> query = session.createQuery(hql, Long.class);
            Long count = query.getSingleResult();
            return count != null ? count : 0;
        } catch (Exception e) {
            System.err.println("[UserDAO] Error getting user count: " + e.getMessage());
            return 0;
        } finally {
            if (session != null) session.close();
        }
    }
}
