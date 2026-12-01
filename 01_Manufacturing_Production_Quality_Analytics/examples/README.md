# Examples - Manufacturing Analytics

## 1. Introduction

This directory contains the Python implementation used in the Manufacturing Production & Quality Analytics project.

The examples demonstrate how PySpark and Databricks Lakeflow Spark Declarative Pipelines are used to process manufacturing datasets.

## 2. Project Source Code

| File | Description |
|---|---|
| my_transformation.py | Contains Bronze ingestion, Silver cleaning and validation, and Gold analytical transformations |

## 3. Technologies Used

- Python
- PySpark
- Databricks Auto Loader
- Lakeflow Spark Declarative Pipelines
- Unity Catalog

## 4. Execution

The Python source file is configured as the source code for the Databricks Lakeflow pipeline.

It should be executed within the configured Databricks pipeline environment.

## 5. Expected Output

The source code creates the following layers:

- Bronze: Raw manufacturing data ingestion.
- Silver: Cleaned and validated manufacturing data.
- Gold: Business-ready analytical datasets.

Refer to the numbered documentation files in the parent directory for detailed explanations of each layer.
