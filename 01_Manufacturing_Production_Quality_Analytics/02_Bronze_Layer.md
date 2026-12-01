# 02 - Bronze Layer: Raw Data Ingestion

## 1. Introduction

The Bronze Layer is the first stage of the Medallion Architecture in the Manufacturing Production & Quality Analytics project.

Its main purpose is to ingest raw manufacturing data from CSV files into Databricks Delta tables while preserving the original source values.

No data cleaning or standardization is performed at this stage.

## 2. Objectives

- Ingest all four manufacturing CSV files.
- Use Databricks Auto Loader for file ingestion.
- Preserve source columns as strings.
- Add ingestion metadata to every record.
- Store the ingested data as Delta streaming tables.

## 3. Source Datasets

The following four CSV files are used:

| Source File | Description |
|---|---|
| machines.csv | Machine and factory information |
| production.csv | Manufacturing production activities |
| quality_inspections.csv | Product quality inspection records |
| machine_downtime.csv | Machine downtime information |

## 4. Bronze Table Mapping

| Source File | Bronze Table |
|---|---|
| machines.csv | bronze_machines |
| production.csv | bronze_production |
| quality_inspections.csv | bronze_quality_inspections |
| machine_downtime.csv | bronze_machine_downtime |

## 5. Source Volume

The CSV files are stored in the Unity Catalog Volume.

**Catalog:** manufacturing  
**Schema:** manufacturing_schema  
**Volume:** landing

**Source Path:**

`/Volumes/manufacturing/manufacturing_schema/landing/`

## 6. Technologies and Concepts

### 6.1 Databricks Auto Loader

Auto Loader is used to incrementally discover and ingest files from the landing Volume.

### 6.2 cloudFiles

The cloudFiles format enables Auto Loader functionality.

### 6.3 Streaming Tables

The `@dp.table` decorator defines streaming tables in the Lakeflow Spark Declarative Pipeline.

### 6.4 Ingestion Metadata

Two metadata columns are added:

- `ingestion_timestamp` – Records when the data was ingested.
- `source_file_name` – Stores the original source file path.

## 7. Implementation

The following Python implementation reads all four CSV files using Auto Loader and creates the Bronze tables.

```python
from pyspark import pipelines as dp

from pyspark.sql.functions import (
    col,
    current_timestamp
)

SOURCE_PATH = "/Volumes/manufacturing/manufacturing_schema/landing/"


def read_csv(file_name):

    return (
        spark.readStream
        .format("cloudFiles")
        .option("cloudFiles.format", "csv")
        .option("header", "true")
        .option("cloudFiles.inferColumnTypes", "false")
        .option("pathGlobFilter", file_name)
        .load(SOURCE_PATH)
    )


def add_bronze_metadata(df):

    return (
        df
        .withColumn(
            "ingestion_timestamp",
            current_timestamp()
        )
        .withColumn(
            "source_file_name",
            col("_metadata.file_path")
        )
    )


@dp.table(name="bronze_machines")
def bronze_machines():
    return add_bronze_metadata(read_csv("machines.csv"))


@dp.table(name="bronze_production")
def bronze_production():
    return add_bronze_metadata(read_csv("production.csv"))


@dp.table(name="bronze_quality_inspections")
def bronze_quality_inspections():
    return add_bronze_metadata(read_csv("quality_inspections.csv"))


@dp.table(name="bronze_machine_downtime")
def bronze_machine_downtime():
    return add_bronze_metadata(read_csv("machine_downtime.csv"))
```

## 8. Code Explanation

| Function / Option | Purpose |
|---|---|
| spark.readStream | Reads incoming files as a stream |
| cloudFiles | Enables Auto Loader |
| cloudFiles.format | Specifies CSV format |
| header | Uses the first row as column names |
| inferColumnTypes | Keeps source values as strings |
| pathGlobFilter | Selects the required CSV file |
| current_timestamp() | Adds ingestion timestamp |
| _metadata.file_path | Captures source file path |
| @dp.table | Defines a pipeline streaming table |

## 9. Bronze Layer Validation

After successful pipeline execution, record counts were checked using SQL.

```sql
SELECT COUNT(*) FROM manufacturing.default.bronze_machines;

SELECT COUNT(*) FROM manufacturing.default.bronze_production;

SELECT COUNT(*) FROM manufacturing.default.bronze_quality_inspections;

SELECT COUNT(*) FROM manufacturing.default.bronze_machine_downtime;
```

## 10. Validation Results

| Bronze Table | Total Records |
|---|---:|
| bronze_machines | 12 |
| bronze_production | 1000 |
| bronze_quality_inspections | 1000 |
| bronze_machine_downtime | 1266 |
| **Total** | **3278** |

All four Bronze tables were successfully created and verified.

## 11. Outcome

The Bronze Layer successfully ingested all four manufacturing datasets using Databricks Auto Loader.

The original source data and ingestion metadata are preserved for further processing in the Silver Layer.

## 12. Next Module

**03 - Silver Layer: Data Cleaning and Validation**

The next stage focuses on data standardization, type conversion, duplicate detection, validation rules, and rejected record handling.
