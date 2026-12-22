# CLE – Weekly Learning Report

## Week 5: Data Modelling

**Participant:** Nikita Bansode  
**Organization:** Celebal Technologies  
**Program:** Celebal Learning Engagement (CLE)  
**Domain:** Big Data & Enterprise Data Warehouse

## 1. Objective

The objective of Week 5 was to understand and implement relational and dimensional data modelling techniques used in database systems, data warehouses and analytical applications.

## 2. Topics Covered

- Relational data modelling
- Entity Relationship Diagrams (ERD)
- Primary and foreign keys
- First, Second and Third Normal Forms
- Normalization and denormalization
- OLTP and OLAP systems
- Dimensional data modelling
- Fact and dimension tables
- Star schema
- Snowflake schema
- Surrogate and natural keys
- Slowly Changing Dimensions (SCD)
- SCD Type 1 and Type 2
- Analytical SQL queries

## 3. Key Learnings

- Normalization reduces data redundancy and improves data integrity.
- Primary and foreign keys establish relationships between entities.
- Fact tables store measurable business transactions, while dimension tables provide descriptive information.
- Star schemas simplify analytical queries through direct relationships between fact and dimension tables.
- Snowflake schemas normalize dimension tables to reduce redundancy.
- Surrogate keys provide independent identifiers for dimension records.
- SCD Type 1 updates existing records without preserving historical values.
- SCD Type 2 maintains historical records using effective dates, version numbers and current-record indicators.
- Analytical SQL queries help generate meaningful business insights.

## 4. Practical Implementation

A retail sales data modelling project was implemented using MySQL and MySQL Workbench.

| Practical | Implementation |
|---|---|
| 1 | Normalized relational database |
| 2 | Star schema |
| 3 | Snowflake schema |
| 4 | SCD Type 1 |
| 5 | SCD Type 2 |
| 6 | Analytical SQL queries |

### Normalized Data Model

Created customer, product, category, order and order-item tables with appropriate primary and foreign key relationships. An EER diagram was generated using MySQL Workbench.

### Star Schema

Implemented dimensional modelling using a central sales fact table and supporting dimension tables for analytical reporting.

### Snowflake Schema

Implemented a snowflake model by organizing dimension information into related normalized tables.

### Slowly Changing Dimensions

Implemented SCD Type 1 to overwrite customer information and SCD Type 2 to preserve customer relocation history using effective dates and version numbers.

### Analytical Queries

Implemented SQL queries for total revenue, order quantity, product performance, category performance, customer revenue, geographical sales, monthly sales, average order value, product ranking and cumulative revenue.

## 5. Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- Visual Studio Code
- Git
- GitHub

## 6. Supporting Materials and Resources

- CLE Week 5 learning materials
- MySQL Reference Manual: https://dev.mysql.com/doc/
- MySQL Workbench Manual: https://dev.mysql.com/doc/workbench/en/
- Practical SQL scripts
- EER diagrams
- Query execution screenshots

## 7. Deliverables

- Normalized relational database model
- Star schema implementation
- Snowflake schema implementation
- MySQL Workbench model files
- SCD Type 1 and Type 2 SQL scripts
- Analytical SQL scripts
- Practical execution evidence
- Weekly learning report

## 8. Assignment Submission Link

https://github.com/nikitabansode783/Celebal-Learning-Experience-CLE-Big-Data-EDW/tree/main/Week-05-Data-Modelling

## 9. Conclusion

Week 5 provided practical experience in designing relational and dimensional data models for retail sales data. The implementation covered database normalization, analytical schemas, historical dimension management and SQL-based business reporting. These activities strengthened my understanding of data modelling techniques used in enterprise data warehouse environments.