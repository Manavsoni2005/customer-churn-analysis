
-- OCCA Customer Churn Analysis
-- File: 02_basic_queries.sql
-- Basic SQL queries for understanding customer data


-- Query 1: Display the first 10 customers
SELECT *
FROM customers
LIMIT 10;


-- Query 2: Count total customers
SELECT COUNT(*) AS Total_Customers
FROM customers;


-- Query 3: Count churned customers
SELECT COUNT(*) AS Churned_Customers
FROM customers
WHERE Churn = 'Yes';


-- Query 4: Count retained customers
SELECT COUNT(*) AS Retained_Customers
FROM customers
WHERE Churn = 'No';


-- Query 5: Calculate the overall churn rate
SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS Churn_Rate_Percent
FROM customers;


-- Query 6: Count customers by gender
SELECT
    gender,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY gender
ORDER BY Total_Customers DESC;


-- Query 7: Count customers by contract type
SELECT
    Contract,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Contract
ORDER BY Total_Customers DESC;


-- Query 8: Calculate average monthly charges
SELECT
    ROUND(AVG(MonthlyCharges), 2) AS Average_Monthly_Charges
FROM customers;


-- Query 9: Find the five customers with the highest monthly charges
SELECT
    customerID,
    Contract,
    MonthlyCharges,
    Churn
FROM customers
ORDER BY MonthlyCharges DESC
LIMIT 5;


-- Query 10: Count customers by churn status
SELECT
    Churn,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Churn
ORDER BY Total_Customers DESC;
