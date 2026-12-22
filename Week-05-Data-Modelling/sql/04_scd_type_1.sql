-- Week 5: Data Modelling
-- Practical 4: Slowly Changing Dimension Type 1
-- Overwrite existing values without maintaining history

USE cle_week05_retail;

-- 1. Create SCD Type 1 Table

CREATE TABLE IF NOT EXISTS dim_customer_scd1 (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- 2. Load Initial Customer Data

INSERT INTO dim_customer_scd1
(customer_id, customer_name, city, state)
SELECT
    customer_id,
    customer_name,
    city,
    state
FROM customers;

-- 3. Display Data Before Update

SELECT 'BEFORE UPDATE' AS stage,
       customer_id,
       customer_name,
       city,
       state
FROM dim_customer_scd1
WHERE customer_id = 1;

-- 4. Customer Changes Location

UPDATE dim_customer_scd1
SET city = 'Hyderabad',
    state = 'Telangana'
WHERE customer_id = 1;

-- 5. Display Data After Update

SELECT 'AFTER UPDATE' AS stage,
       customer_id,
       customer_name,
       city,
       state
FROM dim_customer_scd1
WHERE customer_id = 1;

-- 6. Verify Final Dimension

SELECT * FROM dim_customer_scd1;

-- 7. Verify No Historical Records

SELECT
    customer_id,
    COUNT(*) AS record_count
FROM dim_customer_scd1
GROUP BY customer_id;