# Databricks notebook source
# MAGIC %sql
# MAGIC CREATE SCHEMA IF NOT EXISTS cle_catalog.delta_practice;
# MAGIC
# MAGIC USE CATALOG cle_catalog;
# MAGIC
# MAGIC USE SCHEMA delta_practice;

# COMMAND ----------

# MAGIC %sql
# MAGIC CREATE TABLE IF NOT EXISTS cle_catalog.delta_practice.inventory (
# MAGIC     product_id INT,
# MAGIC     product_name STRING,
# MAGIC     category STRING,
# MAGIC     quantity INT,
# MAGIC     price DOUBLE
# MAGIC )
# MAGIC USING DELTA;

# COMMAND ----------

# MAGIC %sql
# MAGIC INSERT OVERWRITE cle_catalog.delta_practice.inventory
# MAGIC VALUES
# MAGIC     (101, 'Laptop', 'Electronics', 20, 55000),
# MAGIC     (102, 'Mouse', 'Accessories', 100, 800),
# MAGIC     (103, 'Keyboard', 'Accessories', 50, 1500),
# MAGIC     (104, 'Monitor', 'Electronics', 30, 12000),
# MAGIC     (105, 'Headphones', 'Accessories', 40, 2000);
# MAGIC
# MAGIC SELECT *
# MAGIC FROM cle_catalog.delta_practice.inventory
# MAGIC ORDER BY product_id;

# COMMAND ----------

# MAGIC %sql
# MAGIC DESCRIBE HISTORY cle_catalog.delta_practice.inventory;

# COMMAND ----------

# MAGIC %sql
# MAGIC DESCRIBE DETAIL cle_catalog.delta_practice.inventory;

# COMMAND ----------

# MAGIC %sql
# MAGIC MERGE INTO cle_catalog.delta_practice.inventory AS target
# MAGIC USING (
# MAGIC     SELECT * FROM VALUES
# MAGIC         (101, 'Laptop', 'Electronics', 25, 54000.0),
# MAGIC         (103, 'Keyboard', 'Accessories', 60, 1400.0),
# MAGIC         (106, 'Printer', 'Electronics', 15, 8500.0)
# MAGIC     AS source (
# MAGIC         product_id,
# MAGIC         product_name,
# MAGIC         category,
# MAGIC         quantity,
# MAGIC         price
# MAGIC     )
# MAGIC ) AS source
# MAGIC ON target.product_id = source.product_id
# MAGIC
# MAGIC WHEN MATCHED THEN
# MAGIC     UPDATE SET *
# MAGIC
# MAGIC WHEN NOT MATCHED THEN
# MAGIC     INSERT *;

# COMMAND ----------

# MAGIC %sql
# MAGIC SELECT *
# MAGIC FROM cle_catalog.delta_practice.inventory
# MAGIC ORDER BY product_id;

# COMMAND ----------

# MAGIC %sql
# MAGIC SELECT *
# MAGIC FROM cle_catalog.delta_practice.inventory
# MAGIC VERSION AS OF 1
# MAGIC ORDER BY product_id;

# COMMAND ----------

# MAGIC %sql
# MAGIC INSERT INTO cle_catalog.delta_practice.inventory
# MAGIC VALUES
# MAGIC     (107, 'Tablet', 'Electronics', 'invalid_quantity', 25000);

# COMMAND ----------

# MAGIC %sql
# MAGIC RESTORE TABLE cle_catalog.delta_practice.inventory
# MAGIC TO VERSION AS OF 1;
# MAGIC
# MAGIC SELECT *
# MAGIC FROM cle_catalog.delta_practice.inventory
# MAGIC ORDER BY product_id;

# COMMAND ----------

# MAGIC %sql
# MAGIC OPTIMIZE cle_catalog.delta_practice.inventory;
# MAGIC
# MAGIC VACUUM cle_catalog.delta_practice.inventory
# MAGIC RETAIN 168 HOURS DRY RUN;

# COMMAND ----------

# MAGIC %sql
# MAGIC SELECT
# MAGIC     COUNT(*) AS total_products,
# MAGIC     SUM(quantity) AS total_inventory,
# MAGIC     SUM(quantity * price) AS inventory_value
# MAGIC FROM cle_catalog.delta_practice.inventory;
# MAGIC
# MAGIC DESCRIBE HISTORY cle_catalog.delta_practice.inventory;

# COMMAND ----------

