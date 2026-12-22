-- Week 6: Databricks Platform
-- Unity Catalog Setup

CREATE CATALOG IF NOT EXISTS cle_catalog;

USE CATALOG cle_catalog;

CREATE SCHEMA IF NOT EXISTS retail;

USE SCHEMA retail;

CREATE VOLUME IF NOT EXISTS raw_data;

-- Verify catalogs
SHOW CATALOGS;

-- Verify schemas
SHOW SCHEMAS IN cle_catalog;

-- Verify volumes
SHOW VOLUMES IN cle_catalog.retail;

-- Verify managed tables
SHOW TABLES IN cle_catalog.retail;