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
