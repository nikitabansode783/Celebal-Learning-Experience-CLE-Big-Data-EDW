# Week 06 – Databricks Platform

## CLE – Big Data & Enterprise Data Warehousing

## Project Overview

A retail sales analytics implementation demonstrating the core capabilities of Databricks Free Edition.

## Objectives

- Explore the Databricks workspace.
- Configure Unity Catalog.
- Create schemas and volumes.
- Execute notebooks using serverless compute.
- Create managed tables.
- Perform SQL-based sales analysis.
- Explore GitHub integration.

## Architecture

CSV Dataset → Unity Catalog Volume → Databricks Notebook → Managed Delta Table → SQL Analytics

## Unity Catalog Structure

- Catalog: cle_catalog
- Schema: retail
- Volume: raw_data
- Table: sales

## Project Structure

- `data/` – Sample retail sales dataset
- `notebooks/` – Exported Databricks notebooks
- `sql/` – Catalog setup and analytical SQL scripts
- `evidence/` – Practical implementation screenshots
- `documentation/` – Weekly learning report

## Dataset

The dataset contains ten sales transactions with product, category, region, quantity, unit price and sale date information.

## Implementation

1. Create a Databricks workspace folder.
2. Configure Unity Catalog resources.
3. Upload the sales dataset into a volume.
4. Read and process data using a Python notebook.
5. Calculate sales revenue.
6. Save the processed data as a managed table.
7. Execute analytical SQL queries.
8. Explore Git folder integration.

## Technologies Used

- Databricks Free Edition
- Unity Catalog
- PySpark
- SQL
- Delta Lake
- Git and GitHub

## Learning Report

[Week 6 Learning Report](documentation/Weekly_Learning_Report.md)

## Learning Outcome

Practical understanding of the Databricks platform, Unity Catalog, serverless compute, notebooks, SQL Editor and Git integration.

## References

- https://docs.databricks.com/
- https://docs.github.com/