# Data Dictionary - Manufacturing Production & Quality Analytics

## 1. Introduction

A Data Dictionary provides information about the datasets used in a data engineering project.

It explains the purpose of each dataset, its role in the data pipeline, and the corresponding tables created during processing.

This document covers the four manufacturing datasets used in the Manufacturing Production & Quality Analytics project.

## 2. Source Datasets

The project uses four CSV files stored in the Databricks Unity Catalog Volume.

| No. | Dataset | Description |
|---|---|---|
| 1 | machines.csv | Contains machine-related information |
| 2 | production.csv | Contains manufacturing production records |
| 3 | quality_inspections.csv | Contains product quality inspection records |
| 4 | machine_downtime.csv | Contains machine downtime records |

## 3. Dataset Details

### 3.1 Machines Dataset

**Source File:** `machines.csv`

**Purpose:** Stores information related to manufacturing machines.

**Usage:**
- Machine information management.
- Machine-level performance analysis.
- Joining machine information with production records.

**Pipeline Tables:**
- bronze_machines
- silver_machines
- silver_machines_rejected

### 3.2 Production Dataset

**Source File:** `production.csv`

**Purpose:** Stores manufacturing production activity records.

**Usage:**
- Daily production analysis.
- Production trend analysis.
- Machine production performance.

**Pipeline Tables:**
- bronze_production
- silver_production
- silver_production_rejected
- gold_daily_production
- gold_machine_performance

### 3.3 Quality Inspections Dataset

**Source File:** `quality_inspections.csv`

**Purpose:** Stores product quality inspection records.

**Usage:**
- Quality inspection analysis.
- Quality performance monitoring.
- Inspection trend analysis.

**Pipeline Tables:**
- bronze_quality_inspections
- silver_quality_inspections
- silver_quality_inspections_rejected
- gold_quality_analysis

### 3.4 Machine Downtime Dataset

**Source File:** `machine_downtime.csv`

**Purpose:** Stores information related to machine downtime events.

**Usage:**
- Downtime analysis.
- Machine operational monitoring.
- Downtime trend analysis.

**Pipeline Tables:**
- bronze_machine_downtime
- silver_machine_downtime
- silver_machine_downtime_rejected
- gold_downtime_analysis

## 4. Unity Catalog Storage Details

| Configuration | Value |
|---|---|
| Catalog | manufacturing |
| Source Schema | manufacturing_schema |
| Target Schema | default |
| Volume | landing |

**Source Path:**

`/Volumes/manufacturing/manufacturing_schema/landing/`

## 5. Data Processing Layers

| Layer | Purpose |
|---|---|
| Bronze | Raw data ingestion |
| Silver | Data cleaning and validation |
| Gold | Business-level analytics |

## 6. Metadata Columns

The Bronze ingestion process adds the following metadata columns:

| Column | Description |
|---|---|
| ingestion_timestamp | Records the ingestion timestamp |
| source_file_name | Records the source file path |

## 7. Data Quality Summary

The following record counts were verified after pipeline execution.

### Bronze Layer

| Table | Records |
|---|---:|
| bronze_machines | 12 |
| bronze_production | 1000 |
| bronze_quality_inspections | 1000 |
| bronze_machine_downtime | 1266 |
| **Total** | **3278** |

### Silver Layer

| Category | Records |
|---|---:|
| Valid Records | 3276 |
| Rejected Records | 2 |
| **Total** | **3278** |

## 8. Gold Analytical Tables

| Gold Table | Purpose |
|---|---|
| gold_daily_production | Daily production analysis |
| gold_machine_performance | Machine performance analysis |
| gold_quality_analysis | Quality inspection analysis |
| gold_downtime_analysis | Machine downtime analysis |

## 9. Conclusion

This Data Dictionary provides an overview of the manufacturing datasets and their roles in the end-to-end data engineering pipeline.

It helps developers and analysts understand the source data, processing layers, and analytical outputs.
