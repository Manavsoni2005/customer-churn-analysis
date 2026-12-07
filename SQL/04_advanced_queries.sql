
-- 1. Churn rate by contract type
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;


-- 2. Churn rate by customer tenure group
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY tenure_group
ORDER BY MIN(tenure);


-- 3. Churn rate by monthly charges group
SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low charges'
        WHEN MonthlyCharges < 70 THEN 'Medium charges'
        ELSE 'High charges'
    END AS charges_group,
    COUNT(*) AS total_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY charges_group
ORDER BY MIN(MonthlyCharges);


-- 4. Payment methods with at least 100 churned customers
SELECT
    PaymentMethod,
    COUNT(*) AS churned_customers
FROM customers
WHERE Churn = 'Yes'
GROUP BY PaymentMethod
HAVING COUNT(*) >= 100
ORDER BY churned_customers DESC;


-- 5. Compare average monthly charges and tenure by churn status
SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM customers
GROUP BY Churn;


-- 6. Rank contract types by churn rate
WITH ContractChurn AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            AS churned_customers,
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            / COUNT(*) AS churn_rate
    FROM customers
    GROUP BY Contract
)
SELECT
    Contract,
    total_customers,
    churned_customers,
    ROUND(churn_rate, 2) AS churn_rate_percentage,
    RANK() OVER (ORDER BY churn_rate DESC) AS churn_rank
FROM ContractChurn;


-- 7. Customers whose monthly charges are above the overall average
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    Churn
FROM customers
WHERE MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM customers
)
ORDER BY MonthlyCharges DESC;


-- 8. Churn rate by contract type and internet service
SELECT
    Contract,
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM customers
GROUP BY Contract, InternetService
ORDER BY churn_rate_percentage DESC;
