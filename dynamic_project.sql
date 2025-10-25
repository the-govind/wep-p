-- Create database
CREATE DATABASE IF NOT EXISTS dynamic_project;
USE dynamic_project;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT(11) AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO users (name, email, phone, address) VALUES
('John Doe', 'john@example.com', '9876543210', '123 Main Street, Trivandrum'),
('Jane Smith', 'jane@example.com', '8765432109', '456 Oak Avenue, Kochi'),
('Bob Johnson', 'bob@example.com', '7654321098', '789 Pine Road, Calicut');
