-- DuckDB, run from repository root
CREATE OR REPLACE TEMP VIEW customers AS
SELECT *, try_cast(trim(cast(TotalCharges AS VARCHAR)) AS DOUBLE) AS charges_clean
FROM read_csv_auto('customer_churn.csv');
SELECT count(*) AS records, count(distinct customerID) AS customers,
       count(*) - count(charges_clean) AS missing_charges FROM customers;
SELECT Contract, InternetService, count(*) AS customers,
       count(*) FILTER (WHERE Churn='Yes') AS lost,
       round(100 * avg(CASE Churn WHEN 'Yes' THEN 1 WHEN 'No' THEN 0 END),2) AS churn_pct,
       sum(MonthlyCharges) FILTER (WHERE Churn='Yes') AS monthly_charges_of_lost_customers
FROM customers GROUP BY ALL ORDER BY lost DESC;
