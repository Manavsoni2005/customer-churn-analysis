
-- 1. Count customers by gender
SELECT gender, COUNT(*) AS total_customers
FROM customers
GROUP BY gender;


-- 2. Average tenure by churn status
SELECT Churn, ROUND(AVG(tenure), 2) AS average_tenure
FROM customers
GROUP BY Churn;


-- 3. Churn count by contract type
SELECT Contract, Churn, COUNT(*) AS customer_count
FROM customers
GROUP BY Contract, Churn
ORDER BY Contract, Churn;


-- 4. Churn rate by internet service
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY InternetService
ORDER BY churn_rate_percentage DESC;


-- 5. Churn rate by payment method
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate_percentage DESC;


-- 6. Average monthly charges by churn status
SELECT Churn, ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM customers
GROUP BY Churn;


-- 7. Contract types with more than 100 churned customers
SELECT Contract, COUNT(*) AS churned_customers
FROM customers
WHERE Churn = 'Yes'
GROUP BY Contract
HAVING COUNT(*) > 100
ORDER BY churned_customers DESC;


-- 8. Churn rate by technical support availability
SELECT
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY TechSupport
ORDER BY churn_rate_percentage DESC;


-- 9. Churn rate by online security availability
SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY OnlineSecurity
ORDER BY churn_rate_percentage DESC;


-- 10. Customer distribution by tenure group
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY tenure_group
ORDER BY MIN(tenure);
