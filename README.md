# Manufacturing Production & Quality Analytics

## Project Overview

This project implements an end-to-end Data Engineering pipeline using Databricks to analyze manufacturing production, machine performance, quality inspections, and machine downtime.

The solution follows the **Medallion Architecture (Bronze, Silver, Gold)** to transform raw manufacturing data into structured, analytics-ready datasets.

## Project Objectives

- Ingest manufacturing data from CSV files.
- Build Bronze, Silver, and Gold data layers.
- Clean and validate manufacturing records.
- Analyze production and machine performance.
- Monitor quality inspections and machine downtime.
- Create an interactive AI/BI Dashboard.

## Technology Stack

| Technology | Purpose |
|---|---|
| Databricks | Data Engineering platform |
| Python | Data transformations |
| PySpark | Distributed data processing |
| Delta Tables | Data storage |
| Lakeflow Declarative Pipelines | Pipeline development |
| Unity Catalog | Data governance |
| Databricks AI/BI Dashboards | Data visualization |
| GitHub | Project documentation and version control |

## Source Datasets

Four CSV files are used:

1. `machines.csv`
2. `production.csv`
3. `quality_inspections.csv`
4. `machine_downtime.csv`

## Medallion Architecture

### Bronze Layer
- Ingests raw CSV data.
- Creates four Bronze tables.
- Adds ingestion metadata.

### Silver Layer
- Processes and validates records.
- Separates valid and rejected records.
- Creates cleaned Silver tables.

### Gold Layer
- Creates analytical datasets.
- Supports production, machine performance, quality, and downtime analysis.

## Pipeline Validation Results

| Layer | Records |
|---|---:|
| Bronze | 3,278 |
| Silver Valid | 3,276 |
| Silver Rejected | 2 |
| Gold | 952 |

## Databricks Dashboard

The project includes three dashboard pages:

1. Production Overview
2. Machine Performance
3. Quality & Downtime Analysis

**Dashboard URL:**  
[Open Manufacturing Analytics Dashboard](https://dbc-59bf8ec4-415c.cloud.databricks.com/sql/dashboardsv3/01f1ed83673d1a4bb6444e4341615774/pages/62837306?o=7474644655999878)

## Repository Structure

```text
Manufacturing-Production-Quality-Analytics/
│
├── README.md
├── my_transformation.py
│
└── 01_Manufacturing_Production_Quality_Analytics/
    ├── README.md
    ├── 01_Project_Overview.md
    ├── 02_Bronze_Layer.md
    ├── 03_Silver_Layer.md
    ├── 04_Gold_Layer.md
    ├── 05_Lakeflow_Pipeline.md
    ├── 06_AI_BI_Dashboard.md
    │
    ├── assets/
    │   └── README.md
    │
    ├── examples/
    │   ├── README.md
    │   └── my_transformation.py
    │
    └── resources/
        ├── README.md
        ├── data_dictionary.md
        └── validation_queries.sql
```

## Documentation

Detailed project documentation, transformation examples, data dictionary, and SQL validation queries are available inside the `01_Manufacturing_Production_Quality_Analytics` folder.

## Project Outcome

Successfully developed an end-to-end manufacturing analytics pipeline using Databricks Medallion Architecture and created an interactive dashboard to support production and quality analysis.

## Project Architecture

![Manufacturing Architecture](01_Manufacturing_Production_Quality_Analytics/assets/Manufacturing%20Analytics%20Pipeline%20Architecture.png)
