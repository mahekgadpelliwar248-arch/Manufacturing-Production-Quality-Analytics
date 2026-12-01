# 04 - Gold Layer: Business Analytics and Aggregations

## 1. Introduction

The Gold Layer is the final stage of the Medallion Architecture in the Manufacturing Production & Quality Analytics project.

It transforms validated Silver data into business-ready analytical datasets.

The Gold Layer focuses on business-level aggregations and provides meaningful insights into production performance, machine efficiency, product quality, and machine downtime.

## 2. Objectives

- Create business-ready analytical tables.
- Calculate daily production metrics.
- Analyze machine-level performance.
- Monitor product quality.
- Analyze machine downtime.
- Support dashboard development and business decisions.

## 3. Gold Layer Architecture

The Gold Layer uses validated Silver tables as its input.

| Silver Source | Gold Analytical Table |
|---|---|
| silver_production | gold_daily_production |
| silver_machines, silver_production | gold_machine_performance |
| silver_quality_inspections | gold_quality_analysis |
| silver_machine_downtime | gold_downtime_analysis |

## 4. Gold Analytical Tables

Four analytical tables are created in this project.

### 4.1 gold_daily_production

This table provides daily production-level analysis.

It helps analyze:
- Daily production output.
- Production trends over time.
- Manufacturing activity by date.

<text_placeholder />

### 4.2 gold_machine_performance

This table provides machine-level performance information.

It helps analyze:
- Machine-wise production.
- Machine performance metrics.
- Differences in machine output.

### 4.3 gold_quality_analysis

This table provides quality inspection analysis.

It helps analyze:
- Quality inspection records.
- Quality-related metrics.
- Inspection trends and outcomes.

### 4.4 gold_downtime_analysis

This table provides machine downtime analysis.

It helps analyze:
- Downtime records.
- Machine downtime patterns.
- Downtime trends.

## 5. Aggregation Concepts

The Gold Layer uses PySpark transformations and aggregations to prepare analytical datasets.

| Concept | Purpose |
|---|---|
| groupBy() | Groups records by selected columns |
| agg() | Calculates aggregated metrics |
| sum() | Calculates totals |
| avg() | Calculates averages |
| count() | Counts records |
| join() | Combines related datasets |
| Window Functions | Supports analytical calculations |

## 6. Gold Layer Output

The following Gold tables were successfully created.

| Gold Table | Records |
|---|---:|
| gold_daily_production | 731 |
| gold_machine_performance | 12 |
| gold_quality_analysis | 65 |
| gold_downtime_analysis | 144 |
| **Total** | **952** |

## 7. SQL Validation

The following SQL queries can be used to verify the Gold table record counts.

```sql
SELECT COUNT(*) FROM manufacturing.default.gold_daily_production;

SELECT COUNT(*) FROM manufacturing.default.gold_machine_performance;

SELECT COUNT(*) FROM manufacturing.default.gold_quality_analysis;

SELECT COUNT(*) FROM manufacturing.default.gold_downtime_analysis;
```

## 8. Business Value

The Gold Layer provides structured datasets that help answer important manufacturing questions.

| Business Question | Analytical Table |
|---|---|
| How much production is completed daily? | gold_daily_production |
| How do machines perform? | gold_machine_performance |
| What are the quality inspection trends? | gold_quality_analysis |
| Which machines have downtime patterns? | gold_downtime_analysis |

## 9. Outcome

The Gold Layer successfully created four analytical tables using validated Silver data.

These tables provide business-ready information for manufacturing production and quality analysis.

The Gold datasets are used as the foundation for the Databricks AI/BI Dashboard.

## 10. Key Takeaways

- Gold tables provide business-ready data.
- Aggregations help summarize large datasets.
- Machine-level analysis supports performance monitoring.
- Quality analysis helps monitor inspection outcomes.
- Downtime analysis supports operational improvement.
- Gold tables are suitable for dashboard reporting.

## 11. Interview Questions

**Q1. What is the Gold Layer?**

The Gold Layer is the final stage of Medallion Architecture. It contains business-ready and aggregated data.

**Q2. Why do we create Gold tables?**

Gold tables simplify reporting and analytics by providing structured business-level information.

**Q3. What is aggregation?**

Aggregation summarizes data using calculations such as SUM, AVG, and COUNT.

**Q4. What is the difference between Silver and Gold?**

Silver contains cleaned and validated data, while Gold contains business-ready analytical datasets.

**Q5. Which Gold tables were created in this project?**

The project created gold_daily_production, gold_machine_performance, gold_quality_analysis, and gold_downtime_analysis.

## 12. Next Module

**05 - Lakeflow Pipeline: End-to-End Data Processing**

The next module explains how the Bronze, Silver, and Gold transformations are organized and executed through the Databricks Lakeflow pipeline.
