# Clinical SQL Examples

A small SQLite project for practicing clinical data summaries and validation checks with fully synthetic data.

## Dataset

The `clinic_visits` table contains 8 synthetic records. It includes:

- `patient_id`: synthetic patient identifier
- `age_group`: age category
- `service`: service attended
- `systolic_bp`: systolic blood pressure

No real patient data is used.

## SQL examples

The `clinical_visit_summary.sql` script:

- Creates the table and inserts the synthetic records
- Summarizes visit counts, unique patients, and mean blood pressure by age group and service
- Runs five checks for row count, unique patients, missing values, group-service combinations, and overall mean blood pressure

The checks are expected to return `PASS`.

## How to run

Run `clinical_visit_summary.sql` using a SQLite-compatible SQL editor or SQLite command-line tool. Use a new or empty database for the first run because the script creates the `clinic_visits` table.

## Tools

- SQLite
- SQL
