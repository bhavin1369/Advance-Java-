CREATE DATABASE IF NOT EXISTS user_master;
USE user_master;
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50)
);

-- Demo user (plaintext password for demo): username=alice password=password123
INSERT INTO users (username, password, first_name, last_name) VALUES ('alice','password123','Alice','Anderson')
ON DUPLICATE KEY UPDATE username=username;
