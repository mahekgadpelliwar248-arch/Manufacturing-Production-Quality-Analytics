# 05 - Lakeflow Pipeline: End-to-End Data Processing

## 1. Introduction

Databricks Lakeflow Spark Declarative Pipelines is used to build and execute the end-to-end data processing workflow in the Manufacturing Production & Quality Analytics project.

The pipeline manages data transformations across the Bronze, Silver, and Gold layers.

It helps organize data ingestion, cleaning, validation, and analytical processing in a structured workflow.

## 2. Objectives

- Build an end-to-end data processing pipeline.
- Automate Bronze, Silver, and Gold transformations.
- Manage dependencies between data tables.
- Execute transformations using PySpark.
- Monitor pipeline execution and data quality.
- Prepare analytical datasets for dashboard reporting.

## 3. Pipeline Architecture

The project follows the Medallion Architecture.

```text
Manufacturing CSV Files
          |
          v
    Landing Volume
          |
          v
      Bronze Layer
     Raw Data Ingestion
          |
          v
      Silver Layer
  Cleaning & Validation
          |
          v
       Gold Layer
 Business Aggregations
          |
          v
     AI/BI Dashboard
```

## 4. Pipeline Configuration

The pipeline was configured using the following settings.

| Configuration | Value |
|---|---|
| Pipeline Name | Manufacturing Production & Quality Analytics |
| Catalog | manufacturing |
| Target Schema | default |
| Source File | my_transformation.py |
| Processing Framework | PySpark |
| Pipeline Technology | Lakeflow Spark Declarative Pipelines |

## 5. Source Code Organization

The pipeline transformations are maintained in a Python source file.

**File:** `my_transformation.py`

The source file contains the logic for:

1. Bronze data ingestion.
2. Silver data cleaning and validation.
3. Gold business aggregations.

## 6. Pipeline Components

### 6.1 PySpark

PySpark is used to process and transform manufacturing datasets.

### 6.2 Lakeflow Spark Declarative Pipelines

The pipeline framework manages the data processing workflow and table dependencies.

### 6.3 Streaming Tables

Streaming tables are used for incremental ingestion of source data in the Bronze Layer.

### 6.4 Materialized Views

Materialized views are used for Silver and Gold transformations where defined in the pipeline.

### 6.5 Unity Catalog

Unity Catalog manages the project catalog, schemas, volumes, and data tables.

## 7. Pipeline Execution Workflow

The pipeline follows these processing stages:

| Stage | Processing |
|---|---|
| Step 1 | Read CSV files from the landing Volume |
| Step 2 | Create Bronze tables |
| Step 3 | Clean and validate Bronze data |
| Step 4 | Separate valid and rejected records |
| Step 5 | Create Gold analytical tables |
| Step 6 | Make analytical data available for dashboards |

## 8. Pipeline Monitoring

After configuration, the pipeline was executed successfully.

The pipeline interface was used to monitor:
- Pipeline execution status.
- Table creation.
- Transformation progress.
- Successful and failed tasks.

The project pipeline completed successfully.

## 9. Pipeline Output

The pipeline generated the following datasets.

| Layer | Number of Tables |
|---|---:|
| Bronze | 4 |
| Silver Valid | 4 |
| Silver Rejected | 4 |
| Gold | 4 |
| **Total** | **16** |

## 10. Benefits of Using Lakeflow

- Automates data processing.
- Organizes transformations into a managed pipeline.
- Tracks dependencies between tables.
- Supports incremental data ingestion.
- Simplifies pipeline monitoring.
- Helps maintain a structured data workflow.

## 11. Outcome

The Lakeflow pipeline successfully connected the Bronze, Silver, and Gold processing stages.

All 16 output tables were created, and the pipeline completed successfully.

The Gold analytical tables were then used for the Manufacturing Production & Quality Analytics dashboard.

## 12. Interview Questions

**Q1. What is a data pipeline?**

A data pipeline is a sequence of steps that moves and transforms data from source systems to analytical destinations.

**Q2. What is Lakeflow Spark Declarative Pipelines?**

It is a Databricks framework for defining and managing data processing pipelines.

**Q3. What is the role of Unity Catalog?**

Unity Catalog provides centralized governance and management of data assets.

**Q4. What is the difference between streaming tables and materialized views?**

Streaming tables support incremental processing of streaming data, while materialized views maintain results of query-based transformations.

**Q5. Why is pipeline monitoring important?**

It helps identify execution failures, track processing progress, and verify successful data processing.

## 13. Next Module

**06 - AI/BI Dashboard: Manufacturing Analytics and Visualization**

The next module explains how Gold tables are used to build interactive dashboards for production, machine performance, quality, and downtime analysis.
