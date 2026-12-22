# Week 08 – Delta Lake Fundamentals

## Celebal Learning Engagement (CLE)

**Participant:** Nikita Bansode  
**Domain:** Big Data & Enterprise Data Warehouse

## Project Overview

A retail inventory management practical demonstrating Delta Lake fundamentals using Databricks Free Edition.

## Objectives

- Understand Delta Lake and ACID transactions.
- Implement Delta table operations.
- Perform upserts using MERGE.
- Explore time travel and schema enforcement.
- Restore previous table versions.
- Understand OPTIMIZE and VACUUM.

## Practical Implementations

| Operation | Purpose |
|---|---|
| CREATE TABLE | Create managed Delta table |
| INSERT | Load initial inventory records |
| DESCRIBE HISTORY | Inspect transaction history |
| DESCRIBE DETAIL | Verify Delta table metadata |
| MERGE | Update and insert records |
| VERSION AS OF | Query historical data |
| Schema Enforcement | Reject incompatible data |
| RESTORE | Recover previous table state |
| OPTIMIZE | Improve file layout |
| VACUUM DRY RUN | Preview obsolete files |

## Unity Catalog

- Catalog: cle_catalog
- Schema: delta_practice
- Table: inventory

## Validation Results

- Initial products: 5
- Products after MERGE: 6
- Products after RESTORE: 5
- Final inventory quantity: 240
- Final inventory value: 1695000

## Project Structure

- `notebooks/` – Exported Delta Lake notebook
- `evidence/` – Practical execution screenshots
- `documentation/` – Weekly learning report

## Execution Instructions

1. Open Databricks Free Edition.
2. Import the notebook.
3. Connect to serverless compute.
4. Execute notebook cells sequentially.
5. Verify transaction history and final inventory records.

The schema enforcement example intentionally demonstrates a failed insertion. Historical version numbers should be adjusted according to the table history.

## Technologies Used

Delta Lake, Databricks SQL, Apache Spark, Unity Catalog, Git and GitHub.

## Documentation

[Weekly Learning Report](documentation/Weekly_Learning_Report.md)

## Practical Evidence

[Execution Screenshots](evidence/)

## Conclusion

This project demonstrates reliable transactional data processing using Delta Lake, including upserts, time travel, schema enforcement and data recovery.