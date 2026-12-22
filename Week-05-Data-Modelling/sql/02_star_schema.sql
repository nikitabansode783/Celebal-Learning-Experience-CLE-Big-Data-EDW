-- Week 5: Data Modelling
-- Practical 2: Star Schema Implementation

USE cle_week05_retail;

-- 1. Customer Dimension

CREATE TABLE IF NOT EXISTS dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100)
);

-- 2. Product Dimension

CREATE TABLE IF NOT EXISTS dim_product (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    product_name VARCHAR(100),
    category_name VARCHAR(100),
    price DECIMAL(10,2)
);

-- 3. Date Dimension

CREATE TABLE IF NOT EXISTS dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    day_number INT,
    month_number INT,
    month_name VARCHAR(20),
    quarter_number INT,
    year_number INT
);

-- 4. Sales Fact Table

CREATE TABLE IF NOT EXISTS fact_sales (
    sales_key INT AUTO_INCREMENT PRIMARY KEY,
    order_item_id INT NOT NULL UNIQUE,
    order_id INT NOT NULL,
    customer_key INT NOT NULL,
    product_key INT NOT NULL,
    date_key INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2),
    total_amount DECIMAL(12,2),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (product_key)
        REFERENCES dim_product(product_key),

    FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key)
);

-- 5. Load Customer Dimension

INSERT INTO dim_customer
(customer_id, customer_name, city, state)
SELECT customer_id, customer_name, city, state
FROM customers;

-- 6. Load Product Dimension

INSERT INTO dim_product
(product_id, product_name, category_name, price)
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.price
FROM products p
JOIN categories c
    ON p.category_id = c.category_id;

-- 7. Load Date Dimension

INSERT INTO dim_date
SELECT DISTINCT
    CAST(DATE_FORMAT(order_date, '%Y%m%d') AS UNSIGNED),
    order_date,
    DAY(order_date),
    MONTH(order_date),
    MONTHNAME(order_date),
    QUARTER(order_date),
    YEAR(order_date)
FROM orders;

-- 8. Load Sales Fact Table

INSERT INTO fact_sales
(order_item_id, order_id, customer_key,
 product_key, date_key, quantity,
 unit_price, total_amount)

SELECT
    oi.order_item_id,
    o.order_id,
    dc.customer_key,
    dp.product_key,
    dd.date_key,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN dim_customer dc
    ON o.customer_id = dc.customer_id
JOIN dim_product dp
    ON oi.product_id = dp.product_id
JOIN dim_date dd
    ON o.order_date = dd.full_date;

-- 9. Verify Dimension Tables

SELECT * FROM dim_customer;
SELECT * FROM dim_product;
SELECT * FROM dim_date;

-- 10. Verify Fact Table

SELECT * FROM fact_sales;

-- 11. Total Sales and Quantity

SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS total_revenue
FROM fact_sales;

-- 12. Sales by Category

SELECT
    dp.category_name,
    SUM(fs.quantity) AS total_quantity,
    SUM(fs.total_amount) AS total_revenue
FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key
GROUP BY dp.category_name;

-- 13. Sales by City

SELECT
    dc.city,
    SUM(fs.total_amount) AS total_revenue
FROM fact_sales fs
JOIN dim_customer dc
    ON fs.customer_key = dc.customer_key
GROUP BY dc.city
ORDER BY total_revenue DESC;

-- 14. Monthly Sales

SELECT
    dd.year_number,
    dd.month_number,
    dd.month_name,
    SUM(fs.total_amount) AS monthly_revenue
FROM fact_sales fs
JOIN dim_date dd
    ON fs.date_key = dd.date_key
GROUP BY
    dd.year_number,
    dd.month_number,
    dd.month_name
ORDER BY
    dd.year_number,
    dd.month_number;
    
