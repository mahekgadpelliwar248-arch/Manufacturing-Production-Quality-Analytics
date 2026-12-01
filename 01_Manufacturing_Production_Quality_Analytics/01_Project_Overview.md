# 01 - Project Overview

## Introduction
Manufacturing Production & Quality Analytics is an end-to-end Data Engineering project developed using Databricks.

The project analyzes manufacturing production, machine performance, quality inspections, and machine downtime.

## Business Objectives
- Monitor production output.
- Compare actual production with ideal production.
- Analyze machine performance.
- Identify product defects.
- Monitor machine downtime.
- Generate business insights through dashboards.

## Dataset Details

| Dataset | Description |
|---|---|
| machines.csv | Machine information |
| production.csv | Production records |
| quality_inspections.csv | Quality inspection details |
| machine_downtime.csv | Machine downtime records |

## Data Architecture

CSV Source Files → Bronze Layer → Silver Layer → Gold Layer → AI/BI Dashboard

## Tools Used
- Databricks
- Python
- PySpark
- SQL
- Lakeflow Spark Declarative Pipelines
- AI/BI Dashboards

## Expected Outcome
A structured analytics solution that helps understand production efficiency, machine performance, quality issues, and downtime.
