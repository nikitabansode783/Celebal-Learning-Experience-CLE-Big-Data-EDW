# CLE – Weekly Learning Report

## Week 7: Spark Fundamentals

**Participant:** Nikita Bansode  
**Organization:** Celebal Technologies  
**Program:** Celebal Learning Engagement (CLE)  
**Domain:** Big Data & Enterprise Data Warehouse

## 1. Objective

To understand Apache Spark fundamentals and implement core PySpark transformations and distributed data processing operations using Databricks Free Edition.

## 2. Topics Covered

- Spark architecture, driver and executors
- SparkSession and DataFrames
- Transformations and actions
- Lazy evaluation
- Partitions
- Repartition and coalesce
- Narrow and wide transformations
- Shuffle operations
- Spark execution plans

## 3. Key Learnings

- The Spark driver coordinates application execution, while executors process distributed tasks.
- Transformations define DataFrame operations, while actions trigger computation.
- Lazy evaluation allows Spark to optimize execution plans.
- Partitioning enables parallel processing of data.
- Repartition redistributes data across partitions through a shuffle.
- Coalesce can reduce partitions without a full shuffle.
- Narrow transformations do not require redistribution of data across partitions.
- Wide transformations such as groupBy can require shuffle operations.
- Databricks Serverless automatically manages the underlying compute infrastructure.

## 4. Practical Implementation

An employee analytics practical was implemented using a sample CSV dataset containing 20 employee records.

The following operations were performed:

- SparkSession and DataFrame creation
- CSV ingestion and schema inspection
- Select and filter transformations
- Column creation, renaming and removal
- Sorting and distinct operations
- GroupBy and aggregation
- Conditional transformations
- Inner join
- Lazy evaluation and execution plan analysis
- Spark actions
- Partition inspection
- Repartition and coalesce
- Shuffle demonstration
- Distributed computation
- Data validation

## 5. Tools and Technologies

- Apache Spark
- PySpark
- Databricks Free Edition
- Serverless Compute
- Unity Catalog
- Python
- Git and GitHub
- Visual Studio Code

## 6. Learning Resources

- CLE Week 7 learning materials
- Apache Spark documentation: https://spark.apache.org/docs/latest/
- Databricks documentation: https://docs.databricks.com/

## 7. Deliverables

- Employee CSV dataset
- PySpark notebook
- Practical execution screenshots
- Weekly learning report
- Project README

## 8. Assignment Link

https://github.com/nikitabansode783/Celebal-Learning-Experience-CLE-Big-Data-EDW/tree/main/Week-07-Spark

## 9. Conclusion

Week 7 provided practical experience with Apache Spark fundamentals, including DataFrame transformations, actions, lazy evaluation, partitioning and shuffle operations. The practical established a foundation for distributed data processing and subsequent Delta Lake implementations.