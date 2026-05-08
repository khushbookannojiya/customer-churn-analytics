-- =========================================
-- Customer Churn Analysis Queries
-- =========================================

-- Total Customers
SELECT COUNT(*) AS total_customers
FROM telco_churn;


-- Total Churn Customers
SELECT COUNT(*) AS churn_customers
FROM telco_churn
WHERE Churn = 'Yes';


-- Churn Rate Percentage
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telco_churn;


-- Average Monthly Charges by Churn
SELECT
    Churn,
    AVG(MonthlyCharges) AS avg_monthly_charges
FROM telco_churn
GROUP BY Churn;


-- Average Tenure by Churn
SELECT
    Churn,
    AVG(tenure) AS avg_tenure
FROM telco_churn
GROUP BY Churn;


-- Contract Type Distribution
SELECT
    Contract,
    COUNT(*) AS customer_count
FROM telco_churn
GROUP BY Contract;


-- Churn by Contract Type
SELECT
    Contract,
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn
GROUP BY Contract, Churn
ORDER BY Contract;


-- Revenue Risk Analysis
SELECT
    Churn,
    SUM(TotalCharges) AS total_revenue
FROM telco_churn
GROUP BY Churn;


-- Internet Service Churn Analysis
SELECT
    InternetService,
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn
GROUP BY InternetService, Churn
ORDER BY InternetService;


-- Payment Method Churn Analysis
SELECT
    PaymentMethod,
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn
GROUP BY PaymentMethod, Churn
ORDER BY PaymentMethod;


-- Senior Citizen Churn Analysis
SELECT
    SeniorCitizen,
    Churn,
    COUNT(*) AS customer_count
FROM telco_churn
GROUP BY SeniorCitizen, Churn;


-- Top Revenue Customers
SELECT TOP 10
    customerID,
    TotalCharges
FROM telco_churn
ORDER BY TotalCharges DESC;
