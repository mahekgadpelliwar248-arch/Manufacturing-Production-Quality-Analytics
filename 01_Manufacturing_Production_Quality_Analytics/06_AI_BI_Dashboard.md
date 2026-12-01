# 06 - AI/BI Dashboard: Manufacturing Analytics and Visualization

## 1. Introduction

The Databricks AI/BI Dashboard is the visualization layer of the Manufacturing Production & Quality Analytics project.

It uses the Gold analytical tables to present manufacturing information through interactive charts, key performance indicators (KPIs), and filters.

The dashboard helps users understand production trends, machine performance, quality inspection results, and machine downtime.

## 2. Objectives

- Visualize manufacturing production data.
- Monitor production performance.
- Analyze machine-level performance.
- Understand quality inspection results.
- Identify machine downtime patterns.
- Present business insights through interactive dashboards.

## 3. Dashboard Architecture

The dashboard uses the Gold Layer tables as its data source.

```text
Manufacturing CSV Files
          |
          v
    Bronze Layer
          |
          v
    Silver Layer
          |
          v
     Gold Layer
          |
          v
    Databricks SQL
          |
          v
    AI/BI Dashboard
          |
          v
  Manufacturing Insights
```

## 4. Dashboard Pages

The project dashboard contains three pages.

### 4.1 Production Overview

This page provides an overview of manufacturing production activities.

It focuses on:
- Production KPIs.
- Daily production trends.
- Production performance over time.
- Production-related filters.

### 4.2 Machine Performance

This page focuses on machine-level performance analysis.

It helps users understand:
- Machine performance metrics.
- Machine-wise production.
- Performance comparisons.
- Machine-related filters.

### 4.3 Quality & Downtime Analysis

This page provides insights into product quality and machine downtime.

It focuses on:
- Quality inspection analysis.
- Quality-related metrics.
- Machine downtime trends.
- Downtime and quality-related filters.

## 5. Dashboard Components

The dashboard uses different visualization components.

| Component | Purpose |
|---|---|
| KPI Cards | Display important metrics |
| Bar Charts | Compare values across categories |
| Line Charts | Display trends over time |
| Filters | Allow interactive data exploration |
| Tables | Display detailed analytical information |

## 6. Gold Tables Used

The dashboard uses the following Gold tables.

| Gold Table | Dashboard Usage |
|---|---|
| gold_daily_production | Production Overview |
| gold_machine_performance | Machine Performance |
| gold_quality_analysis | Quality & Downtime Analysis |
| gold_downtime_analysis | Quality & Downtime Analysis |

## 7. Interactive Features

The dashboard includes filters that allow users to explore the available data.

Interactive features help users:
- Filter dashboard results.
- Compare production metrics.
- Explore machine performance.
- Review quality inspection information.
- Analyze downtime patterns.

## 8. Dashboard Technology

| Technology | Purpose |
|---|---|
| Databricks SQL | Query and analyze Gold tables |
| Databricks AI/BI Dashboards | Build interactive visualizations |
| Unity Catalog | Manage and access project data |
| Gold Layer | Provide analytical datasets |

## 9. Published Dashboard

The dashboard was successfully published in Databricks.

**Dashboard Name:** Manufacturing Production & Quality Analytics

**Dashboard Link:**

[Open Manufacturing Production & Quality Analytics Dashboard](https://dbc-59bf8ec4-415c.cloud.databricks.com/sql/dashboardsv3/01f1ed83673d1a4bb6444e4341615774/pages/62837306?o=7474644655999878)

## 10. Business Benefits

The dashboard helps manufacturing teams:

- Monitor daily production activities.
- Compare machine performance.
- Review quality inspection trends.
- Understand downtime patterns.
- Explore operational information through interactive filters.
- Support data-driven manufacturing decisions.

## 11. Outcome

A three-page Databricks AI/BI Dashboard was successfully created and published.

The dashboard presents manufacturing analytics using the Gold Layer datasets.

It provides a consolidated view of production, machine performance, quality, and downtime information.

## 12. Interview Questions

**Q1. What is a dashboard?**

A dashboard is a visual interface that displays important information using KPIs, charts, and tables.

**Q2. What is a KPI?**

A Key Performance Indicator is a measurable value used to track performance against a business objective.

**Q3. Why do we use Gold tables in dashboards?**

Gold tables contain business-ready analytical data that is suitable for reporting and visualization.

**Q4. What is the purpose of dashboard filters?**

Filters allow users to explore specific subsets of data.

**Q5. What is Databricks AI/BI Dashboard?**

It is a Databricks feature used to create and publish interactive business intelligence dashboards.

## 13. Project Completion

The Manufacturing Production & Quality Analytics project successfully implements an end-to-end data engineering workflow using:

- Unity Catalog
- Databricks Volumes
- Auto Loader
- PySpark
- Medallion Architecture
- Lakeflow Spark Declarative Pipelines
- Databricks SQL
- AI/BI Dashboards

The project transforms raw manufacturing CSV files into validated and business-ready analytical datasets and presents the results through an interactive dashboard.
