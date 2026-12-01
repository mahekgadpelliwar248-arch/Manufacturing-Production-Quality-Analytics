# Resources - Manufacturing Production & Quality Analytics

## 1. Introduction

This directory contains supporting documentation and SQL resources used in the Manufacturing Production & Quality Analytics project.

These resources help understand the source datasets, table structures, data validation, and analytical outputs.

## 2. Directory Structure

| File | Description |
|---|---|
| data_dictionary.md | Documents source datasets, columns, and their descriptions |
| validation_queries.sql | Contains SQL queries used to validate Bronze, Silver, and Gold tables |

## 3. Data Dictionary

The data dictionary provides information about the four manufacturing source datasets:

- machines.csv
- production.csv
- quality_inspections.csv
- machine_downtime.csv

It helps users understand the purpose and structure of each dataset.

## 4. SQL Validation Queries

SQL validation queries are used to:

- Verify Bronze table record counts.
- Check Silver valid and rejected records.
- Verify Gold analytical table counts.
- Support data quality checks.

## 5. Technologies

- Databricks SQL
- Unity Catalog
- PySpark
- Delta Tables

## 6. Usage

These resources can be referred to while understanding, validating, and maintaining the manufacturing analytics pipeline.
