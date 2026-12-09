-- Synthetic clinical visit data
CREATE TABLE clinic_visits (
    patient_id TEXT,
    age_group TEXT,
    service TEXT,
    systolic_bp INTEGER
);

INSERT INTO clinic_visits (patient_id, age_group, service, systolic_bp) VALUES
    ('P01', 'under_50', 'Family', 118),
    ('P02', 'under_50', 'Emergency', 132),
    ('P03', 'under_50', 'Family', 124),
    ('P04', '50_plus', 'Internal', 145),
    ('P05', '50_plus', 'Emergency', 158),
    ('P06', '50_plus', 'Internal', 138),
    ('P07', 'under_50', 'Emergency', 128),
    ('P08', '50_plus', 'Family', 130);

-- Summary by age group and service
SELECT
    age_group,
    service,
    COUNT(*) AS visit_count,
    COUNT(DISTINCT patient_id) AS unique_patients,
    ROUND(AVG(systolic_bp), 1) AS mean_bp
FROM clinic_visits
GROUP BY age_group, service
ORDER BY age_group, service;

-- Test 1: total row count
SELECT CASE WHEN COUNT(*) = 8 THEN 'PASS' ELSE 'FAIL' END AS test_total_rows
FROM clinic_visits;

-- Test 2: unique patient count
SELECT CASE WHEN COUNT(DISTINCT patient_id) = 8
            THEN 'PASS' ELSE 'FAIL' END AS test_unique_patients
FROM clinic_visits;

-- Test 3: missing values
SELECT CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END AS test_no_missing
FROM clinic_visits
WHERE patient_id IS NULL
   OR age_group IS NULL
   OR service IS NULL
   OR systolic_bp IS NULL;

-- Test 4: age group-service combinations
SELECT CASE WHEN COUNT(*) = 5 THEN 'PASS' ELSE 'FAIL' END AS test_group_service_combinations
FROM (
    SELECT age_group, service
    FROM clinic_visits
    GROUP BY age_group, service
);

-- Test 5: overall mean systolic blood pressure
SELECT CASE WHEN ABS(AVG(systolic_bp) - 134.125) < 0.001
            THEN 'PASS' ELSE 'FAIL' END AS test_mean_bp
FROM clinic_visits;
