# CLE – Weekly Learning Report

## Week 8: Delta Lake Fundamentals

**Participant:** Nikita Bansode  
**Organization:** Celebal Technologies  
**Program:** Celebal Learning Engagement (CLE)  
**Domain:** Big Data & Enterprise Data Warehouse

## 1. Objective

To understand Delta Lake fundamentals and implement reliable data storage, transactional operations, upserts and data recovery using Databricks Free Edition.

## 2. Topics Covered

- Delta Lake architecture
- Transaction log
- ACID transactions
- Delta table creation
- MERGE and upsert operations
- Time travel
- Schema enforcement
- RESTORE
- OPTIMIZE
- VACUUM

## 3. Key Learnings

- Delta Lake extends data lake storage with transactional capabilities.
- The transaction log maintains a versioned history of table changes.
- ACID properties provide atomicity, consistency, isolation and durability.
- MERGE enables updates and inserts in a single transactional operation.
- Time travel allows access to previous table versions.
- Schema enforcement prevents incompatible data from being written.
- RESTORE recovers a previous table state by creating a new table version.
- OPTIMIZE improves data file layout.
- VACUUM removes obsolete data files according to the retention policy.

## 4. Practical Implementation

A retail inventory management practical was implemented using a managed Delta table.

The following activities were performed:

- Created a Delta table containing five products.
- Inspected table metadata and transaction history.
- Updated two existing products and inserted one new product using MERGE.
- Queried historical data using time travel.
- Demonstrated schema enforcement using an incompatible data type.
- Restored the original table version.
- Executed OPTIMIZE and previewed VACUUM using DRY RUN.
- Verified final inventory records and transaction history.

## 5. Tools and Technologies

- Delta Lake
- Databricks Free Edition
- Apache Spark
- Databricks SQL
- Unity Catalog
- Git and GitHub
- Visual Studio Code

## 6. Learning Resources

- CLE Week 8 learning materials
- Delta Lake documentation: https://docs.delta.io/
- Databricks documentation: https://docs.databricks.com/

## 7. Deliverables

- Delta Lake implementation notebook
- Practical execution screenshots
- Weekly learning report
- Project README

## 8. Assignment Link

https://github.com/nikitabansode783/Celebal-Learning-Experience-CLE-Big-Data-EDW/tree/main/Week-08-Delta-Lake

## 9. Conclusion

Week 8 provided practical experience with Delta Lake transactional capabilities, upserts, historical data access, schema enforcement, table restoration and storage optimization. These concepts support reliable and maintainable enterprise data engineering pipelines.