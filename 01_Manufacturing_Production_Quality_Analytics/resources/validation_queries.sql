-- =====================================================
-- Manufacturing Production & Quality Analytics
-- SQL Validation Queries
-- =====================================================

-- 1. BRONZE LAYER VALIDATION

SELECT COUNT(*) AS total_machines
FROM manufacturing.default.bronze_machines;

SELECT COUNT(*) AS total_production_records
FROM manufacturing.default.bronze_production;

SELECT COUNT(*) AS total_quality_inspections
FROM manufacturing.default.bronze_quality_inspections;

SELECT COUNT(*) AS total_downtime_records
FROM manufacturing.default.bronze_machine_downtime;


-- 2. SILVER VALID RECORD VALIDATION

SELECT COUNT(*) AS valid_machines
FROM manufacturing.default.silver_machines;

SELECT COUNT(*) AS valid_production_records
FROM manufacturing.default.silver_production;

SELECT COUNT(*) AS valid_quality_records
FROM manufacturing.default.silver_quality_inspections;

SELECT COUNT(*) AS valid_downtime_records
FROM manufacturing.default.silver_machine_downtime;


-- 3. SILVER REJECTED RECORD VALIDATION

SELECT COUNT(*) AS rejected_machines
FROM manufacturing.default.silver_machines_rejected;

SELECT COUNT(*) AS rejected_production_records
FROM manufacturing.default.silver_production_rejected;

SELECT COUNT(*) AS rejected_quality_records
FROM manufacturing.default.silver_quality_inspections_rejected;

SELECT COUNT(*) AS rejected_downtime_records
FROM manufacturing.default.silver_machine_downtime_rejected;


-- 4. GOLD LAYER VALIDATION

SELECT COUNT(*) AS daily_production_records
FROM manufacturing.default.gold_daily_production;

SELECT COUNT(*) AS machine_performance_records
FROM manufacturing.default.gold_machine_performance;

SELECT COUNT(*) AS quality_analysis_records
FROM manufacturing.default.gold_quality_analysis;

SELECT COUNT(*) AS downtime_analysis_records
FROM manufacturing.default.gold_downtime_analysis;


-- 5. BRONZE TOTAL RECORD COUNT

SELECT
    (SELECT COUNT(*) FROM manufacturing.default.bronze_machines) +
    (SELECT COUNT(*) FROM manufacturing.default.bronze_production) +
    (SELECT COUNT(*) FROM manufacturing.default.bronze_quality_inspections) +
    (SELECT COUNT(*) FROM manufacturing.default.bronze_machine_downtime)
    AS total_bronze_records;


-- 6. SILVER VALID TOTAL RECORD COUNT

SELECT
    (SELECT COUNT(*) FROM manufacturing.default.silver_machines) +
    (SELECT COUNT(*) FROM manufacturing.default.silver_production) +
    (SELECT COUNT(*) FROM manufacturing.default.silver_quality_inspections) +
    (SELECT COUNT(*) FROM manufacturing.default.silver_machine_downtime)
    AS total_valid_records;


-- 7. SILVER REJECTED TOTAL RECORD COUNT

SELECT
    (SELECT COUNT(*) FROM manufacturing.default.silver_machines_rejected) +
    (SELECT COUNT(*) FROM manufacturing.default.silver_production_rejected) +
    (SELECT COUNT(*) FROM manufacturing.default.silver_quality_inspections_rejected) +
    (SELECT COUNT(*) FROM manufacturing.default.silver_machine_downtime_rejected)
    AS total_rejected_records;


-- =====================================================
-- EXPECTED VALIDATION RESULTS
-- =====================================================

-- Bronze Total Records: 3278
-- Silver Valid Records: 3276
-- Silver Rejected Records: 2
-- Gold Total Records: 952
