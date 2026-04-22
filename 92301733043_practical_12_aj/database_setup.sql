-- Database Setup Script for User Authentication System
-- This script creates the database and user_master table required by the application

-- Create Database
CREATE DATABASE IF NOT EXISTS auth_db;
USE auth_db;

-- Create user_master table
CREATE TABLE IF NOT EXISTS user_master (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    last_access_time TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample users (with bcrypt hashed passwords)
-- Note: Generate bcrypt hashes using jBcrypt or an online tool
-- Example: password "password123" hashed with jBcrypt

INSERT INTO user_master (username, password_hash, role, last_access_time) VALUES
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36jbMb9a', 'ADMIN', NULL),
('user1', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36jbMb9a', 'USER', NULL),
('user2', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36jbMb9a', 'USER', NULL);

-- Query to verify data
SELECT id, username, role, last_access_time FROM user_master;
