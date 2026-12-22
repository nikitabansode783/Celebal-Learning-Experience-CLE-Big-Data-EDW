-- Week 6: Databricks Platform
-- Retail Sales Analysis

USE CATALOG cle_catalog;

USE SCHEMA retail;

-- Query 1: Display all sales records

SELECT *
FROM cle_catalog.retail.sales;


-- Query 2: Total sales summary

SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue
FROM cle_catalog.retail.sales;


-- Query 3: Category-wise revenue

SELECT
    category,
    SUM(revenue) AS total_revenue
FROM cle_catalog.retail.sales
GROUP BY category
ORDER BY total_revenue DESC;


-- Query 4: Region-wise revenue

SELECT
    region,
    SUM(revenue) AS total_revenue
FROM cle_catalog.retail.sales
GROUP BY region
ORDER BY total_revenue DESC;


-- Query 5: Product performance

SELECT
    product,
    SUM(quantity) AS units_sold,
    SUM(revenue) AS total_revenue
FROM cle_catalog.retail.sales
GROUP BY product
ORDER BY total_revenue DESC;


-- Query 6: Table metadata

DESCRIBE TABLE EXTENDED cle_catalog.retail.sales;