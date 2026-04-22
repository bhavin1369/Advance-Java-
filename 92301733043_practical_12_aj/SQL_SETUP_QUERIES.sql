-- ============================================
-- DATABASE SETUP QUERIES FOR USER AUTHENTICATION
-- ============================================

-- Step 1: Create Database
CREATE DATABASE IF NOT EXISTS auth_db;

-- Step 2: Use the database
USE auth_db;

-- Step 3: Create user_master table
CREATE TABLE IF NOT EXISTS user_master (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    last_access_time TIMESTAMP NULL DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- INSERT SAMPLE DATA
-- ============================================

-- Sample users with bcrypt hashed passwords
-- Password: "password123" hashed with bcrypt (cost 10)
-- Hash: $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36jbMb9a

INSERT INTO user_master (username, password_hash, role) VALUES
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36jbMb9a', 'ADMIN');

INSERT INTO user_master (username, password_hash, role) VALUES
('user1', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36jbMb9a', 'USER');

INSERT INTO user_master (username, password_hash, role) VALUES
('user2', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36jbMb9a', 'USER');

-- ============================================
-- VERIFY DATA
-- ============================================

-- Check all users
SELECT id, username, role, last_access_time FROM user_master;

-- ============================================
-- UPDATE JDBC PROPERTIES
-- ============================================
-- Update file: src/main/resources/jdbc.properties
-- Set the following values:
/*
jdbc.url=jdbc:mysql://localhost:3306/auth_db?useSSL=false&serverTimezone=UTC
jdbc.user=root
jdbc.password=your_mysql_password
jdbc.driver=com.mysql.cj.jdbc.Driver
*/

-- ============================================
-- USEFUL QUERIES FOR TESTING
-- ============================================

-- Find user by username
SELECT id, username, role, last_access_time FROM user_master WHERE username = 'admin';

-- Get password hash for authentication
SELECT password_hash FROM user_master WHERE username = 'admin';

-- Update last access time
UPDATE user_master SET last_access_time = NOW() WHERE id = 1;

-- Check last access time
SELECT username, last_access_time FROM user_master WHERE id = 1;

-- Delete a user (if needed)
DELETE FROM user_master WHERE username = 'user2';

-- Drop table (if needed)
DROP TABLE IF EXISTS user_master;

-- Drop database (if needed)
DROP DATABASE IF EXISTS auth_db;
