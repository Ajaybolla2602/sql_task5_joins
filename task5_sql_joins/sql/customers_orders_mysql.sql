-- Create database (optional)
CREATE DATABASE IF NOT EXISTS task5db;
USE task5db;

-- Drop tables if they already exist
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

-- Create Customers table
CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(50) NOT NULL,
  city VARCHAR(50)
);

-- Create Orders table
CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product VARCHAR(50),
  amount DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Insert sample Customers
INSERT INTO Customers (customer_id, customer_name, city) VALUES
(1,'Alice','Hyderabad'),
(2,'Bob','Mumbai'),
(3,'Charlie','Delhi'),
(4,'David','Chennai');

-- Insert sample Orders

SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO Orders (order_id, customer_id, product, amount) VALUES
(101,1,'Laptop',60000.00),
(102,1,'Mouse',800.00),
(103,3,'Keyboard',1500.00),
(104,5,'Monitor',12000.00);

SET FOREIGN_KEY_CHECKS = 1;

