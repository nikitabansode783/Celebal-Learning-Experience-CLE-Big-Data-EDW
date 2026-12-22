# Week 07 – Spark Fundamentals

## Celebal Learning Engagement (CLE)

**Participant:** Nikita Bansode  
**Domain:** Big Data & Enterprise Data Warehouse

## Project Overview

An employee analytics practical demonstrating Apache Spark fundamentals using PySpark and Databricks Free Edition.

## Objectives

- Understand Spark architecture and distributed processing.
- Implement core PySpark transformations and actions.
- Demonstrate lazy evaluation.
- Explore partitions and shuffle operations.
- Analyze Spark execution plans.

## Dataset

The employee dataset contains 20 records and six attributes:

- Employee ID
- Name
- Department
- City
- Salary
- Experience

## Practical Implementations

- SparkSession and DataFrame creation
- Select and filter
- Column transformations
- Sorting and distinct operations
- GroupBy and aggregation
- Conditional transformations
- Inner join
- Lazy evaluation
- Spark actions
- Partition inspection
- Repartition and coalesce
- Shuffle operations
- Distributed computation
- Data validation

## Unity Catalog

- Catalog: cle_catalog
- Schema: spark_practice
- Volume: raw_data

## Project Structure

- `data/` – Employee CSV dataset
- `notebooks/` – Exported PySpark notebook
- `evidence/` – Practical execution screenshots
- `documentation/` – Weekly learning report

## Execution Instructions

1. Open Databricks Free Edition.
2. Import the PySpark notebook.
3. Connect to serverless compute.
4. Create the required schema and volume.
5. Upload employees.csv to the Unity Catalog volume.
6. Execute the notebook cells sequentially.
7. Verify the final validation results.

## Validation Results

- Employee records: 20
- Dataset columns: 6
- Distinct departments: 4
- Inner join records: 20
- Distributed computation groups: 10

## Technologies Used

Apache Spark, PySpark, Databricks, Unity Catalog, Python, Git and GitHub.

## Documentation

[Weekly Learning Report](documentation/Weekly_Learning_Report.md)

## Practical Evidence

[Execution Screenshots](evidence/)

## Conclusion

The practical demonstrates core Spark transformations, actions, lazy evaluation, partition management and shuffle operations using Databricks serverless compute.