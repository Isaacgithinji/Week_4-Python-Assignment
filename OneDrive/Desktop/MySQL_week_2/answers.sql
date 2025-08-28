-- ===================================================
-- Database Setup
-- ===================================================

-- Use the salesdb database
USE salesdb;

-- ===================================================
-- 1. Customers Table
-- ===================================================
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20)
);

-- Insert sample customer data
INSERT INTO customers (first_name, last_name, email, phone)
VALUES 
    ('Isaac', 'Githinji', 'isaac.m.githinji@gmail.com', '+254701093564'),
    ('Alice', 'Njonjo', 'alicenjonjo254@gmail.com', '+254702790689');

-- ===================================================
-- 2. Assignment Queries: Introduction to SQL
-- ===================================================

-- 2.1 Retrieve checkNumber, paymentDate, and amount from the payments table
SELECT checkNumber, paymentDate, amount
FROM payments;

-- 2.2 Retrieve orderDate, requiredDate, and status of orders that are 'In Process', sorted by orderDate descending
SELECT orderDate, requiredDate, status
FROM orders
WHERE status = 'In Process'
ORDER BY orderDate DESC;

-- 2.3 Display firstName, lastName, and email of employees with jobTitle 'Sales Rep', ordered by employeeNumber descending
SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;

-- 2.4 Retrieve all columns and records from the offices table
SELECT *
FROM offices;

-- 2.5 Fetch productName and quantityInStock from products table, sorted by buyPrice ascending, limit to 5 records
SELECT productName, quantityInStock
FROM products
ORDER BY buyPrice ASC
LIMIT 5;
