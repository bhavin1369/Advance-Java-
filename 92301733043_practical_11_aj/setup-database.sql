-- ============================================================
-- FIX "Invalid Username or Password" Error
-- Copy and paste ALL of this into MySQL
-- ============================================================

-- Create database
CREATE DATABASE IF NOT EXISTS user_master;

-- Use the database
USE user_master;

-- Drop old table (if exists)
DROP TABLE IF EXISTS users;

-- Create users table
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50)
);

-- Insert demo user(s)
INSERT INTO users (username, password, first_name, last_name) VALUES
('alice', 'password123', 'Alice', 'Anderson');

-- Optional: Add more test users
-- INSERT INTO users (username, password, first_name, last_name) VALUES
-- ('bob', 'secret456', 'Bob', 'Smith'),
-- ('charlie', 'mypass789', 'Charlie', 'Brown');

-- Verify data was inserted correctly
SELECT * FROM users;

-- You should see 1 row:
-- id=1, username=alice, password=password123, first_name=Alice, last_name=Anderson

-- Optional: Check the exact data alice will use for login
SELECT * FROM users WHERE username='alice' AND password='password123';

-- If you see 1 row above, login will work!
