# 03 - Silver Layer: Data Cleaning and Validation

## 1. Introduction

The Silver Layer is the second stage of the Medallion Architecture in the Manufacturing Production & Quality Analytics project.

The main purpose of this layer is to clean, standardize, validate, and transform the raw data received from the Bronze Layer.

Valid records are stored in Silver tables, while invalid records are separated into rejected tables for data quality monitoring.

## 2. Objectives

- Clean and standardize raw manufacturing data.
- Convert columns into appropriate data types.
- Handle null and invalid values.
- Identify duplicate records.
- Apply data validation rules.
- Separate valid and rejected records.
- Maintain data quality across all datasets.

## 3. Silver Layer Architecture

The Silver Layer processes the four Bronze tables:

| Bronze Source | Silver Valid Table |
|---|---|
| bronze_machines | silver_machines |
| bronze_production | silver_production |
| bronze_quality_inspections | silver_quality_inspections |
| bronze_machine_downtime | silver_machine_downtime |

Rejected records are stored separately:

- silver_machines_rejected
- silver_production_rejected
- silver_quality_inspections_rejected
- silver_machine_downtime_rejected

## 4. Data Cleaning and Transformation

### 4.1 Text Standardization

Text columns are cleaned to maintain consistent values.

Examples include:
- Removing unnecessary spaces.
- Standardizing text values.
- Handling empty text values.

### 4.2 Data Type Conversion

Columns are converted into appropriate data types wherever required.

Examples:
- Date columns into DATE.
- Numeric columns into INTEGER or DOUBLE.
- Timestamp columns into TIMESTAMP.

### 4.3 Null Value Handling

Null or missing values are checked using validation rules.

Records that fail required-field checks are handled according to the rejection logic.

### 4.4 Duplicate Detection

Duplicate records are identified using the applicable business keys.

This helps avoid duplicate data in analytical tables.

## 5. Data Quality Validation

Validation rules are applied to identify records that do not satisfy the expected conditions.

Examples of validation checks:

| Validation Area | Purpose |
|---|---|
| Required Fields | Check mandatory columns |
| Data Types | Verify correct data types |
| Duplicate Records | Identify duplicate keys |
| Numeric Values | Validate numeric fields |
| Text Values | Check standardized text |
| Business Rules | Verify dataset-specific conditions |

## 6. Valid and Rejected Records

The Silver Layer separates records into two categories.

### 6.1 Valid Records

Records that pass the configured validation rules are stored in the main Silver tables.

### 6.2 Rejected Records

Records that fail one or more validation rules are stored in separate rejected tables.

This allows invalid records to be reviewed without mixing them with clean analytical data.

## 7. Implementation Concepts

The Silver transformation uses PySpark and Lakeflow Spark Declarative Pipelines.

Important functions and concepts include:

| Function / Concept | Purpose |
|---|---|
| PySpark DataFrame | Processes structured data |
| withColumn() | Creates or updates columns |
| trim() | Removes extra spaces |
| cast() | Converts data types |
| when() | Applies conditional logic |
| isNull() | Checks missing values |
| Window | Supports duplicate detection |
| @dp.materialized_view | Defines materialized views in the pipeline |

## 8. Silver Layer Output

The pipeline creates the following valid and rejected tables.

### Valid Tables

| Table Name | Records |
|---|---:|
| silver_machines | 12 |
| silver_production | 1000 |
| silver_quality_inspections | 1000 |
| silver_machine_downtime | 1264 |

### Rejected Tables

| Table Name | Records |
|---|---:|
| silver_machines_rejected | 0 |
| silver_production_rejected | 0 |
| silver_quality_inspections_rejected | 0 |
| silver_machine_downtime_rejected | 2 |

## 9. Data Quality Validation Results

| Metric | Count |
|---|---:|
| Total Bronze Records | 3278 |
| Total Valid Silver Records | 3276 |
| Total Rejected Records | 2 |

The two rejected records were identified in the machine downtime dataset.

## 10. SQL Validation

The following SQL queries can be used to verify Silver table record counts.

```sql
SELECT COUNT(*) FROM manufacturing.default.silver_machines;

SELECT COUNT(*) FROM manufacturing.default.silver_production;

SELECT COUNT(*) FROM manufacturing.default.silver_quality_inspections;

SELECT COUNT(*) FROM manufacturing.default.silver_machine_downtime;

SELECT COUNT(*) FROM manufacturing.default.silver_machine_downtime_rejected;
```

## 11. Outcome

The Silver Layer successfully transformed the raw Bronze data into clean and validated datasets.

A total of 3,276 valid records and 2 rejected records were produced.

The validated Silver data is now ready for business-level aggregations and analytics in the Gold Layer.

## 12. Key Takeaways

- Data cleaning improves data quality.
- Type conversion makes data suitable for analysis.
- Duplicate detection prevents repeated records.
- Validation rules identify incorrect data.
- Rejected tables support data quality monitoring.

## 13. Interview Questions

**Q1. What is the purpose of the Silver Layer?**

The Silver Layer cleans, standardizes, and validates raw data.

**Q2. What is data validation?**

Data validation checks whether records satisfy defined quality rules.

**Q3. Why are rejected records stored separately?**

To isolate invalid records and prevent them from affecting analytical results.

**Q4. What is duplicate detection?**

It identifies repeated records based on selected business keys.

**Q5. What is the difference between Bronze and Silver?**

Bronze stores ingested raw data, while Silver stores cleaned and validated data.

## 14. Next Module

**04 - Gold Layer: Business Analytics and Aggregations**

The next stage focuses on creating business-ready analytical tables for production, machine performance, quality, and downtime analysis.
