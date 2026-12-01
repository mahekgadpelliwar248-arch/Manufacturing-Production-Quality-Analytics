# Manufacturing Production & Quality Analytics

## Overview
This project focuses on analyzing manufacturing production, machine performance, product quality, and machine downtime using Databricks.

## Project Objectives
- Analyze daily manufacturing production.
- Monitor machine performance and downtime.
- Identify product quality issues.
- Build analytical datasets for business insights.
- Create an interactive AI/BI dashboard.

## Technology Stack
- Databricks
- Python
- PySpark
- SQL
- Lakeflow Spark Declarative Pipelines
- Databricks AI/BI Dashboard

## Project Architecture

**CSV Files → Bronze → Silver → Gold → Dashboard**

## Source Datasets
1. Machines
2. Production
3. Quality Inspections
4. Machine Downtime

## Project Modules

| Module | Description |
|---|---|
| 01 | Project Overview |
| 02 | Bronze Layer |
| 03 | Silver Layer |
| 04 | Gold Layer |
| 05 | Dashboard |

## Dashboard
[Open Manufacturing Analytics Dashboard](https://dbc-59bf8ec4-415c.cloud.databricks.com/sql/dashboardsv3/01f1ed83673d1a4bb6444e4341615774/pages/62837306?o=7474644655999878)

## Pipeline Source Code
See `examples/my_transformation.py`.

## Project Outcome
Developed an end-to-end manufacturing analytics solution using the Medallion Architecture for data ingestion, validation, transformation, and visualization.

## Project Architecture

![Manufacturing Architecture](01_Manufacturing_Production_Quality_Analytics/assets/Manufacturing%20Analytics%20Pipeline%20Architecture.png)

## Dashboard Screenshots

### 1. Production Overview

![Production Overview](assets/dashboard_screenshots/Screenshot%202026-12-01%20191947.png)

### 2. Machine Performance

![Machine Performance](assets/dashboard_screenshots/Screenshot%202026-12-01%20192025.png)

### 3. Quality & Downtime Analysis

![Quality & Downtime Analysis](assets/dashboard_screenshots/Screenshot%202026-12-01%20192040.png)

