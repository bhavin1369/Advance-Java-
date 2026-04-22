package com.library;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

/**
 * IssueDAO - Data Access Object for Issue Entity using Hibernate ORM
 * Manages book issue/return operations
 */
public class IssueDAO {

    // CREATE: Issue a new book to user
    public static boolean issueBook(Issue issue) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            session.save(issue);
            transaction.commit();
            System.out.println("[IssueDAO] Book issued successfully");
            return true;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[IssueDAO] Error issuing book: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // READ: Get all issues
    public static List<Issue> getAllIssues() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM Issue ORDER BY issueId DESC";
            Query<Issue> query = session.createQuery(hql, Issue.class);
            return query.getResultList();
        } catch (Exception e) {
            System.err.println("[IssueDAO] Error retrieving all issues: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // READ: Get issue by ID
    public static Issue getIssueById(int issueId) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            return session.get(Issue.class, issueId);
        } catch (Exception e) {
            System.err.println("[IssueDAO] Error retrieving issue: " + e.getMessage());
            return null;
        } finally {
            if (session != null) session.close();
        }
    }

    // SEARCH: Get issues by user
    public static List<Issue> getIssuesByUser(int userId) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM Issue WHERE user.userId = :userId ORDER BY issueDate DESC";
            Query<Issue> query = session.createQuery(hql, Issue.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } catch (Exception e) {
            System.err.println("[IssueDAO] Error retrieving user issues: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // SEARCH: Get pending issues (not returned)
    public static List<Issue> getPendingIssues() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM Issue WHERE returnDate IS NULL ORDER BY issueDate ASC";
            Query<Issue> query = session.createQuery(hql, Issue.class);
            return query.getResultList();
        } catch (Exception e) {
            System.err.println("[IssueDAO] Error retrieving pending issues: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // UPDATE: Modify issue details
    public static boolean updateIssue(Issue issue) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            session.update(issue);
            transaction.commit();
            System.out.println("[IssueDAO] Issue updated: ID " + issue.getIssueId());
            return true;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[IssueDAO] Error updating issue: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // DELETE: Remove an issue record
    public static boolean deleteIssue(int issueId) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();

            Issue issue = session.get(Issue.class, issueId);
            if (issue != null) {
                session.delete(issue);
                transaction.commit();
                System.out.println("[IssueDAO] Issue deleted: ID " + issueId);
                return true;
            }
            transaction.rollback();
            return false;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[IssueDAO] Error deleting issue: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // Get total count of issues
    public static long getIssueCount() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "SELECT COUNT(*) FROM Issue";
            Query<Long> query = session.createQuery(hql, Long.class);
            Long count = query.getSingleResult();
            return count != null ? count : 0;
        } catch (Exception e) {
            System.err.println("[IssueDAO] Error getting issue count: " + e.getMessage());
            return 0;
        } finally {
            if (session != null) session.close();
        }
    }
}
