-- Week 5: Data Modelling
-- Practical 1: Normalized Relational Model
-- Database: MySQL
-- Project: Retail Sales Management

CREATE DATABASE IF NOT EXISTS cle_week05_retail;

USE cle_week05_retail;

-- 1. Customers Table

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    state VARCHAR(100)
);

-- 2. Categories Table

CREATE TABLE IF NOT EXISTS categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- 3. Products Table

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

-- 4. Orders Table

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 5. Order Items Table

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- Insert Customers

INSERT INTO customers VALUES
(1, 'Aarav Sharma', 'Mumbai', 'Maharashtra'),
(2, 'Priya Patil', 'Pune', 'Maharashtra'),
(3, 'Rahul Verma', 'Delhi', 'Delhi'),
(4, 'Sneha Joshi', 'Bengaluru', 'Karnataka');

-- Insert Categories

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Accessories');

-- Insert Products

INSERT INTO products VALUES
(101, 'Laptop', 1, 55000.00),
(102, 'Smartphone', 1, 25000.00),
(103, 'Keyboard', 2, 1500.00),
(104, 'Mouse', 2, 800.00);

-- Insert Orders

INSERT INTO orders VALUES
(1001, 1, '2026-01-10'),
(1002, 2, '2026-01-11'),
(1003, 3, '2026-02-05'),
(1004, 4, '2026-02-10'),
(1005, 1, '2026-03-15');

-- Insert Order Items

INSERT INTO order_items VALUES
(1, 1001, 101, 1, 55000.00),
(2, 1001, 104, 2, 800.00),
(3, 1002, 102, 1, 25000.00),
(4, 1003, 103, 3, 1500.00),
(5, 1004, 104, 2, 800.00),
(6, 1005, 102, 2, 25000.00);

-- Verify Tables

SHOW TABLES;

SELECT * FROM customers;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

-- Verify Relationships

SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    cat.category_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS total_amount
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON oi.product_id = p.product_id
JOIN categories cat
    ON p.category_id = cat.category_id;