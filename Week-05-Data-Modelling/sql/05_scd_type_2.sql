-- Week 5: Data Modelling
-- Practical 5: Slowly Changing Dimension Type 2
-- Maintain historical records using effective dates

USE cle_week05_retail;

-- 1. Create SCD Type 2 Dimension

CREATE TABLE IF NOT EXISTS dim_customer_scd2 (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    effective_start_date DATE NOT NULL,
    effective_end_date DATE NOT NULL,
    is_current BOOLEAN NOT NULL DEFAULT TRUE,
    version_number INT NOT NULL DEFAULT 1,
    UNIQUE (customer_id, version_number)
);

-- 2. Load Initial Customer Records

INSERT INTO dim_customer_scd2
(
    customer_id,
    customer_name,
    city,
    state,
    effective_start_date,
    effective_end_date,
    is_current,
    version_number
)
SELECT
    customer_id,
    customer_name,
    city,
    state,
    '2026-01-01',
    '9999-12-31',
    TRUE,
    1
FROM customers;

-- 3. Display Original Record

SELECT * FROM dim_customer_scd2
WHERE customer_id = 1;

-- 4. Expire Old Record and Insert New Version

START TRANSACTION;

UPDATE dim_customer_scd2
SET effective_end_date = '2026-03-31',
    is_current = FALSE
WHERE customer_id = 1
AND is_current = TRUE;

INSERT INTO dim_customer_scd2
(
    customer_id,
    customer_name,
    city,
    state,
    effective_start_date,
    effective_end_date,
    is_current,
    version_number
)
VALUES
(
    1,
    'Aarav Sharma',
    'Hyderabad',
    'Telangana',
    '2026-04-01',
    '9999-12-31',
    TRUE,
    2
);

COMMIT;

-- 5. Display Complete Customer History

SELECT
    customer_id,
    customer_name,
    city,
    state,
    effective_start_date,
    effective_end_date,
    is_current,
    version_number
FROM dim_customer_scd2
WHERE customer_id = 1
ORDER BY version_number;

-- 6. Display Current Customer Records

SELECT * FROM dim_customer_scd2
WHERE is_current = TRUE;

-- 7. Display Historical Records

SELECT * FROM dim_customer_scd2
WHERE is_current = FALSE;

-- 8. Point-in-Time Query: March 2026

SELECT
    customer_id,
    customer_name,
    city,
    state
FROM dim_customer_scd2
WHERE customer_id = 1
AND '2026-03-15' BETWEEN
    effective_start_date AND effective_end_date;

-- 9. Point-in-Time Query: May 2026

SELECT
    customer_id,
    customer_name,
    city,
    state
FROM dim_customer_scd2
WHERE customer_id = 1
AND '2026-05-15' BETWEEN
    effective_start_date AND effective_end_date;

-- 10. Verify Current Record Integrity

SELECT
    customer_id,
    SUM(is_current) AS current_records
FROM dim_customer_scd2
GROUP BY customer_id;

-- 11. Compare SCD Type 1 and Type 2

SELECT
    'SCD Type 1' AS dimension_type,
    COUNT(*) AS total_records
FROM dim_customer_scd1

UNION ALL

SELECT
    'SCD Type 2',
    COUNT(*)
FROM dim_customer_scd2;