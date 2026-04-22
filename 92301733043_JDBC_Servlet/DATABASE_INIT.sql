-- Library Management System - Database Setup Script
-- Run this script to set up the database and initialize with demo data
-- ============================================================================

-- Step 1: Create Database
CREATE DATABASE IF NOT EXISTS studentdb;
USE studentdb;

-- Step 2: Create users table
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL
);

-- Step 3: Create books table
CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity INT NOT NULL
);

-- Step 4: Create issue table
CREATE TABLE IF NOT EXISTS issue (
    issue_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL,
    return_date DATE,
    fine INT DEFAULT 0,
    FOREIGN KEY(user_id) REFERENCES users(user_id),
    FOREIGN KEY(book_id) REFERENCES books(book_id)
);

-- Step 5: Insert demo admin user
-- Email: admin@library.com
-- Password: admin123
INSERT INTO users (name, email, password, role) VALUES
('Admin User', 'admin@library.com', 'admin123', 'admin')
ON DUPLICATE KEY UPDATE password=VALUES(password), role=VALUES(role);

-- Step 6: Insert demo books
INSERT INTO books (title, author, category, quantity) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 5),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 3),
('1984', 'George Orwell', 'Fiction', 2),
('Sapiens', 'Yuval Noah Harari', 'Non-Fiction', 4),
('Dune', 'Frank Herbert', 'Science', 6),
('Clean Code', 'Robert C. Martin', 'Technology', 8),
('Design Patterns', 'Gang of Four', 'Technology', 3);

-- Step 7: Verify data
SELECT 'Users created' as message;
SELECT * FROM users;

SELECT 'Books created' as message;
SELECT * FROM books;

-- END OF SCRIPT
-- To use this script:
-- 1. Open MySQL command line or MySQL Workbench
-- 2. Copy and paste all the commands above
-- 3. Execute
-- 4. You should see the demo user and books created
