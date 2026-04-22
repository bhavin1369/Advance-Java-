-- ============================================================
-- Library Management System - Database Initialization Script
-- Database: MySQL 8.0+
-- Purpose: Create all necessary tables and insert sample data
-- ============================================================

-- Drop existing database (optional - comment out for production)
-- DROP DATABASE IF EXISTS studentdb;

-- Create database
CREATE DATABASE IF NOT EXISTS studentdb;
USE studentdb;

-- ============================================================
-- Users Table
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_email (email),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- Books Table
-- ============================================================
CREATE TABLE IF NOT EXISTS books (
    book_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_title (title),
    INDEX idx_author (author),
    INDEX idx_category (category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- Issue Table (for book borrowing)
-- ============================================================
CREATE TABLE IF NOT EXISTS issue (
    issue_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    book_id BIGINT NOT NULL,
    issue_date DATE NOT NULL,
    return_date DATE,
    fine INT DEFAULT 0,

    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,

    INDEX idx_user_id (user_id),
    INDEX idx_book_id (book_id),
    INDEX idx_issue_date (issue_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- Insert Test Data
-- ============================================================

-- Clear existing data
TRUNCATE TABLE issue;
TRUNCATE TABLE users;
TRUNCATE TABLE books;

-- ============================================================
-- Insert Admin User
-- Email: admin@library.com
-- Password: admin123 (BCrypt hashed)
-- ============================================================
INSERT INTO users (name, email, password, role) VALUES
('Admin User', 'admin@library.com', '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy2I5Zm', 'ADMIN');

-- ============================================================
-- Insert Sample Users
-- ============================================================
INSERT INTO users (name, email, password, role) VALUES
('John Doe', 'john@example.com', '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy2I5Zm', 'USER'),
('Jane Smith', 'jane@example.com', '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy2I5Zm', 'USER'),
('Mike Wilson', 'mike@example.com', '$2a$10$slYQmyNdGzin7olVN3p5Be7DlH.PKZbv5H8KnzzVgXXbVxzy2I5Zm', 'USER');

-- ============================================================
-- Insert Sample Books (Classic Fiction)
-- ============================================================
INSERT INTO books (title, author, category, quantity) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Classic Fiction', 5),
('To Kill a Mockingbird', 'Harper Lee', 'Classic Fiction', 3),
('1984', 'George Orwell', 'Dystopian', 4),
('Pride and Prejudice', 'Jane Austen', 'Classic Romance', 6),
('Wuthering Heights', 'Emily Bronte', 'Classic Romance', 2);

-- ============================================================
-- Insert Sample Books (Modern Fiction)
-- ============================================================
INSERT INTO books (title, author, category, quantity) VALUES
('The Hunger Games', 'Suzanne Collins', 'Young Adult', 7),
('Divergent', 'Veronica Roth', 'Young Adult', 5),
('The Fault in Our Stars', 'John Green', 'Young Adult', 4),
('Percy Jackson: The Lightning Thief', 'Rick Riordan', 'Young Adult', 3),
('Harry Potter and the Sorcerers Stone', 'J.K. Rowling', 'Fantasy', 8);

-- ============================================================
-- Insert Sample Books (Technology)
-- ============================================================
INSERT INTO books (title, author, category, quantity) VALUES
('Clean Code', 'Robert C. Martin', 'Technology', 6),
('The Pragmatic Programmer', 'David Thomas', 'Technology', 4),
('Design Patterns', 'Gang of Four', 'Technology', 3),
('Introduction to Algorithms', 'Cormen, Leiserson', 'Technology', 2),
('Code: The Hidden Language', 'Charles Petzold', 'Technology', 5);

-- ============================================================
-- Insert Sample Books (History)
-- ============================================================
INSERT INTO books (title, author, category, quantity) VALUES
('A Brief History of Time', 'Stephen Hawking', 'Science', 3),
('Sapiens', 'Yuval Noah Harari', 'History', 4),
('The Art of War', 'Sun Tzu', 'History', 5),
('Napoleon: A Life', 'Andrew Roberts', 'Biography', 2),
('The Rise and Fall of the Third Reich', 'William L. Shirer', 'History', 1);

-- ============================================================
-- Verify Data
-- ============================================================
SELECT '=== Users ===' as '';
SELECT COUNT(*) as total_users FROM users;
SELECT user_id, name, email, role FROM users;

SELECT '=== Books ===' as '';
SELECT COUNT(*) as total_books FROM books;
SELECT SUM(quantity) as total_books_quantity FROM books;
SELECT category, COUNT(*) as count FROM books GROUP BY category;

SELECT '=== Statistics ===' as '';
SELECT
    (SELECT COUNT(*) FROM users) as total_users,
    (SELECT COUNT(*) FROM books) as total_books,
    (SELECT SUM(quantity) FROM books) as books_in_inventory;

-- ============================================================
-- Useful Queries for Testing
-- ============================================================

-- Find books by category
-- SELECT * FROM books WHERE category = 'Technology';

-- Find books by author
-- SELECT * FROM books WHERE author LIKE '%Rowling%';

-- Find available books with quantity
-- SELECT * FROM books WHERE quantity > 0 ORDER BY quantity DESC;

-- Check user login (for testing)
-- SELECT * FROM users WHERE email = 'admin@library.com';

-- Get book count by category
-- SELECT category, COUNT(*) as count, SUM(quantity) as total FROM books GROUP BY category;

-- ============================================================
-- Notes for Spring Boot Application
-- ============================================================
-- 1. Password is: admin123 (BCrypt hashed)
-- 2. Database URL: jdbc:mysql://localhost:3306/studentdb
-- 3. User: root
-- 4. Password: root (change in production!)
-- 5. Spring Boot will auto-create tables if they don't exist
--    (set spring.jpa.hibernate.ddl-auto=update in application.properties)
-- ============================================================
