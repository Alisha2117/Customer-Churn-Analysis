CREATE DATABASE customer_churn;
USE customer_churn;
RENAME TABLE customer_data TO churn_data;
SELECT COUNT(*) AS Total_Customers
FROM churn_data;
show tables;
SELECT *
FROM churn_data
LIMIT 5;
DESCRIBE churn_data;
SELECT customerID,
COUNT(*) AS Duplicate_Count
FROM churn_data
GROUP BY customerID
HAVING COUNT(*) > 1;
SELECT *
FROM churn_data
WHERE customerID IS NULL;
SELECT
Churn,
COUNT(*) AS Customers
FROM churn_data
GROUP BY Churn;
SELECT
ROUND(
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2
) AS Churn_Rate
FROM churn_data;
SELECT
    Churn,
    COUNT(*) AS Customers
FROM churn_data
GROUP BY Churn;
SELECT
    Gender,
    Churn,
    COUNT(*) AS Customers
FROM churn_data
GROUP BY Gender, Churn;
SELECT
    Contract,
    Churn,
    COUNT(*) AS Customers
FROM churn_data
GROUP BY Contract, Churn;
SELECT
    InternetService,
    COUNT(*) AS Customers
FROM churn_data
GROUP BY InternetService;
SELECT
    PaymentMethod,
    COUNT(*) AS Customers
FROM churn_data
GROUP BY PaymentMethod;
SELECT
    ROUND(AVG(MonthlyCharges),2) AS Avg_Monthly_Charges
FROM churn_data;
SELECT
    ROUND(AVG(tenure),2) AS Avg_Tenure
FROM churn_data;
SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM churn_data
GROUP BY Contract
ORDER BY Churn_Rate DESC;
SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) *100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM churn_data
GROUP BY InternetService
ORDER BY Churn_Rate DESC;
SELECT
    PaymentMethod,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM churn_data
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;
SELECT
    Churn,
    ROUND(AVG(MonthlyCharges),2) AS Avg_Monthly_Charges
FROM churn_data
GROUP BY Churn;
SELECT
    Churn,
    ROUND(AVG(tenure),2) AS Avg_Tenure
FROM churn_data
GROUP BY Churn;
SELECT
    SeniorCitizen,
    COUNT(*) AS Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
        2
    ) AS Churn_Rate
FROM churn_data
GROUP BY SeniorCitizen;
SELECT
    customerID,
    MonthlyCharges,
    TotalCharges
FROM churn_data
ORDER BY MonthlyCharges DESC
LIMIT 10;
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Contract
FROM churn_data
WHERE tenure > 60
ORDER BY tenure DESC;