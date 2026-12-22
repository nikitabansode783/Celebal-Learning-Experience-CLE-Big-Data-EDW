-- Week 5: Data Modelling
-- Practical 3: Snowflake Schema Implementation
-- Database: MySQL

USE cle_week05_retail;

-- 1. State Dimension

CREATE TABLE IF NOT EXISTS snow_dim_state (
    state_key INT AUTO_INCREMENT PRIMARY KEY,
    state_name VARCHAR(100) NOT NULL UNIQUE
);

-- 2. City Dimension

CREATE TABLE IF NOT EXISTS snow_dim_city (
    city_key INT AUTO_INCREMENT PRIMARY KEY,
    city_name VARCHAR(100) NOT NULL,
    state_key INT NOT NULL,
    UNIQUE (city_name, state_key),
    FOREIGN KEY (state_key)
        REFERENCES snow_dim_state(state_key)
);

-- 3. Customer Dimension

CREATE TABLE IF NOT EXISTS snow_dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    customer_name VARCHAR(100),
    city_key INT NOT NULL,
    FOREIGN KEY (city_key)
        REFERENCES snow_dim_city(city_key)
);

-- 4. Category Dimension

CREATE TABLE IF NOT EXISTS snow_dim_category (
    category_key INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL UNIQUE,
    category_name VARCHAR(100)
);

-- 5. Product Dimension

CREATE TABLE IF NOT EXISTS snow_dim_product (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL UNIQUE,
    product_name VARCHAR(100),
    category_key INT NOT NULL,
    price DECIMAL(10,2),
    FOREIGN KEY (category_key)
        REFERENCES snow_dim_category(category_key)
);

-- 6. Date Dimension

CREATE TABLE IF NOT EXISTS snow_dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    month_number INT,
    month_name VARCHAR(20),
    quarter_number INT,
    year_number INT
);

-- 7. Sales Fact Table

CREATE TABLE IF NOT EXISTS snow_fact_sales (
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
        REFERENCES snow_dim_customer(customer_key),

    FOREIGN KEY (product_key)
        REFERENCES snow_dim_product(product_key),

    FOREIGN KEY (date_key)
        REFERENCES snow_dim_date(date_key)
);

-- 8. Load State Dimension

INSERT INTO snow_dim_state (state_name)
SELECT DISTINCT state
FROM customers;

-- 9. Load City Dimension

INSERT INTO snow_dim_city (city_name, state_key)
SELECT DISTINCT
    c.city,
    s.state_key
FROM customers c
JOIN snow_dim_state s
    ON c.state = s.state_name;

-- 10. Load Customer Dimension

INSERT INTO snow_dim_customer
(customer_id, customer_name, city_key)
SELECT
    c.customer_id,
    c.customer_name,
    ci.city_key
FROM customers c
JOIN snow_dim_state s
    ON c.state = s.state_name
JOIN snow_dim_city ci
    ON c.city = ci.city_name
    AND s.state_key = ci.state_key;

-- 11. Load Category Dimension

INSERT INTO snow_dim_category
(category_id, category_name)
SELECT category_id, category_name
FROM categories;

-- 12. Load Product Dimension

INSERT INTO snow_dim_product
(product_id, product_name, category_key, price)
SELECT
    p.product_id,
    p.product_name,
    c.category_key,
    p.price
FROM products p
JOIN snow_dim_category c
    ON p.category_id = c.category_id;

-- 13. Load Date Dimension

INSERT INTO snow_dim_date
SELECT DISTINCT
    CAST(DATE_FORMAT(order_date, '%Y%m%d') AS UNSIGNED),
    order_date,
    MONTH(order_date),
    MONTHNAME(order_date),
    QUARTER(order_date),
    YEAR(order_date)
FROM orders;

-- 14. Load Sales Fact Table

INSERT INTO snow_fact_sales
(order_item_id, order_id, customer_key,
 product_key, date_key, quantity,
 unit_price, total_amount)

SELECT
    oi.order_item_id,
    o.order_id,
    c.customer_key,
    p.product_key,
    d.date_key,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN snow_dim_customer c
    ON o.customer_id = c.customer_id
JOIN snow_dim_product p
    ON oi.product_id = p.product_id
JOIN snow_dim_date d
    ON o.order_date = d.full_date;

-- 15. Verify All Tables

SELECT * FROM snow_dim_state;
SELECT * FROM snow_dim_city;
SELECT * FROM snow_dim_customer;
SELECT * FROM snow_dim_category;
SELECT * FROM snow_dim_product;
SELECT * FROM snow_dim_date;
SELECT * FROM snow_fact_sales;

-- 16. Revenue by State

SELECT
    st.state_name,
    SUM(f.quantity) AS total_quantity,
    SUM(f.total_amount) AS total_revenue
FROM snow_fact_sales f
JOIN snow_dim_customer c
    ON f.customer_key = c.customer_key
JOIN snow_dim_city ci
    ON c.city_key = ci.city_key
JOIN snow_dim_state st
    ON ci.state_key = st.state_key
GROUP BY st.state_name
ORDER BY total_revenue DESC;

-- 17. Revenue by Category

SELECT
    c.category_name,
    SUM(f.quantity) AS total_quantity,
    SUM(f.total_amount) AS total_revenue
FROM snow_fact_sales f
JOIN snow_dim_product p
    ON f.product_key = p.product_key
JOIN snow_dim_category c
    ON p.category_key = c.category_key
GROUP BY c.category_name
ORDER BY total_revenue DESC;

-- 18. Star vs Snowflake Validation

SELECT
    'Star Schema' AS model,
    COUNT(*) AS total_records,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS total_revenue
FROM fact_sales

UNION ALL

SELECT
    'Snowflake Schema',
    COUNT(*),
    SUM(quantity),
    SUM(total_amount)
FROM snow_fact_sales;