package com.library;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

/**
 * BookDAO - Data Access Object for Book Entity using Hibernate ORM
 * Implements CRUD operations: Create, Read, Update, Delete
 */
public class BookDAO {

    // CREATE: Add a new book
    public static boolean addBook(Book book) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            session.save(book);
            transaction.commit();
            System.out.println("[BookDAO] Book added: " + book.getTitle());
            return true;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[BookDAO] Error adding book: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // READ: Get all books
    public static List<Book> getAllBooks() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM Book ORDER BY bookId DESC";
            Query<Book> query = session.createQuery(hql, Book.class);
            return query.getResultList();
        } catch (Exception e) {
            System.err.println("[BookDAO] Error retrieving all books: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // READ: Get book by ID
    public static Book getBookById(int bookId) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            return session.get(Book.class, bookId);
        } catch (Exception e) {
            System.err.println("[BookDAO] Error retrieving book: " + e.getMessage());
            return null;
        } finally {
            if (session != null) session.close();
        }
    }

    // SEARCH: Search books by title
    public static List<Book> searchBooksByTitle(String title) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM Book WHERE LOWER(title) LIKE LOWER(CONCAT('%', :title, '%')) ORDER BY title";
            Query<Book> query = session.createQuery(hql, Book.class);
            query.setParameter("title", title);
            return query.getResultList();
        } catch (Exception e) {
            System.err.println("[BookDAO] Error searching books: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // SEARCH: Get books by category
    public static List<Book> getBooksByCategory(String category) {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "FROM Book WHERE category = :category ORDER BY title";
            Query<Book> query = session.createQuery(hql, Book.class);
            query.setParameter("category", category);
            return query.getResultList();
        } catch (Exception e) {
            System.err.println("[BookDAO] Error retrieving books by category: " + e.getMessage());
            return List.of();
        } finally {
            if (session != null) session.close();
        }
    }

    // UPDATE: Modify an existing book
    public static boolean updateBook(Book book) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();
            session.update(book);
            transaction.commit();
            System.out.println("[BookDAO] Book updated: " + book.getTitle());
            return true;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[BookDAO] Error updating book: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // DELETE: Remove a book
    public static boolean deleteBook(int bookId) {
        Session session = null;
        Transaction transaction = null;

        try {
            session = HibernateUtil.openSession();
            transaction = session.beginTransaction();

            Book book = session.get(Book.class, bookId);
            if (book != null) {
                session.delete(book);
                transaction.commit();
                System.out.println("[BookDAO] Book deleted: ID " + bookId);
                return true;
            }
            transaction.rollback();
            return false;
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            System.err.println("[BookDAO] Error deleting book: " + e.getMessage());
            return false;
        } finally {
            if (session != null) session.close();
        }
    }

    // Get total count of books
    public static long getBookCount() {
        Session session = null;
        try {
            session = HibernateUtil.openSession();
            String hql = "SELECT COUNT(*) FROM Book";
            Query<Long> query = session.createQuery(hql, Long.class);
            Long count = query.getSingleResult();
            return count != null ? count : 0;
        } catch (Exception e) {
            System.err.println("[BookDAO] Error getting book count: " + e.getMessage());
            return 0;
        } finally {
            if (session != null) session.close();
        }
    }
}
