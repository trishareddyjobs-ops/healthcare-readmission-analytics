-- Healthcare Readmission Analytics: analyst query pack
-- Uses the PATIENT_ENCOUNTERS table defined in snowflake/healthcare_warehouse.sql.
-- All records are synthetic; these queries are for portfolio analysis only.

-- 1. Executive KPI snapshot
SELECT
    COUNT(*) AS total_encounters,
    ROUND(AVG(READMITTED_30_DAYS) * 100, 2) AS overall_30_day_readmission_pct,
    ROUND(AVG(TOTAL_COST), 2) AS average_encounter_cost,
    ROUND(AVG(LENGTH_OF_STAY), 2) AS average_length_of_stay,
    COUNT_IF(RISK_CATEGORY = 'High') AS high_risk_encounters
FROM PATIENT_ENCOUNTERS;

-- 2. Readmission rate by diagnosis
SELECT
    DIAGNOSIS,
    COUNT(*) AS encounter_count,
    ROUND(AVG(READMITTED_30_DAYS) * 100, 2) AS readmission_rate_pct,
    ROUND(AVG(LENGTH_OF_STAY), 2) AS avg_length_of_stay
FROM PATIENT_ENCOUNTERS
GROUP BY DIAGNOSIS
ORDER BY readmission_rate_pct DESC;

-- 3. Readmission and cost by risk category
SELECT
    RISK_CATEGORY,
    COUNT(*) AS encounter_count,
    ROUND(AVG(READMITTED_30_DAYS) * 100, 2) AS readmission_rate_pct,
    ROUND(AVG(TOTAL_COST), 2) AS avg_encounter_cost
FROM PATIENT_ENCOUNTERS
GROUP BY RISK_CATEGORY
ORDER BY readmission_rate_pct DESC;

-- 4. Payer mix and average encounter cost
SELECT
    INSURANCE_TYPE,
    COUNT(*) AS encounter_count,
    ROUND(AVG(TOTAL_COST), 2) AS avg_encounter_cost,
    ROUND(SUM(TOTAL_COST), 2) AS total_encounter_cost
FROM PATIENT_ENCOUNTERS
GROUP BY INSURANCE_TYPE
ORDER BY encounter_count DESC;

-- 5. Length-of-stay bands for operational review
SELECT
    CASE
        WHEN LENGTH_OF_STAY <= 3 THEN '1-3 days'
        WHEN LENGTH_OF_STAY <= 7 THEN '4-7 days'
        WHEN LENGTH_OF_STAY <= 14 THEN '8-14 days'
        ELSE '15+ days'
    END AS length_of_stay_band,
    COUNT(*) AS encounter_count,
    ROUND(AVG(READMITTED_30_DAYS) * 100, 2) AS readmission_rate_pct,
    ROUND(AVG(TOTAL_COST), 2) AS avg_encounter_cost
FROM PATIENT_ENCOUNTERS
GROUP BY 1
ORDER BY MIN(LENGTH_OF_STAY);

-- 6. Monthly encounter and readmission trend
SELECT
    DATE_TRUNC('MONTH', ADMISSION_DATE) AS admission_month,
    COUNT(*) AS encounter_count,
    ROUND(AVG(READMITTED_30_DAYS) * 100, 2) AS readmission_rate_pct,
    ROUND(AVG(TOTAL_COST), 2) AS avg_encounter_cost
FROM PATIENT_ENCOUNTERS
GROUP BY 1
ORDER BY 1;

-- 7. Compare previous-admission history with readmission outcome
SELECT
    CASE
        WHEN PREVIOUS_ADMISSIONS = 0 THEN 'No previous admissions'
        WHEN PREVIOUS_ADMISSIONS = 1 THEN '1 previous admission'
        ELSE '2+ previous admissions'
    END AS prior_admission_group,
    COUNT(*) AS encounter_count,
    ROUND(AVG(READMITTED_30_DAYS) * 100, 2) AS readmission_rate_pct
FROM PATIENT_ENCOUNTERS
GROUP BY 1
ORDER BY 1;
