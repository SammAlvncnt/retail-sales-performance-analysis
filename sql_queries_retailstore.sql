USE retailsDB;

-- TABLE CHECK
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES;

-- PREVIEW DATA
SELECT * FROM retail_store_clean;

-- TOTAL REVENUE
SELECT SUM(revenue) AS total_revenue
FROM retail_store_clean;

-- CATEGORY REVENUE
SELECT category,
SUM(revenue) AS total_revenue
FROM retail_store_clean
GROUP BY category
ORDER BY total_revenue DESC;

-- REVENUE BY LOCATION & PRECENTAGE
SELECT 
location,
SUM(revenue) AS total_revenue,
COUNT(*) AS total_transactions,
 SUM(revenue) / COUNT(*) AS avg_transaction_value,
ROUND(
COUNT(*) * 100.0 / (SELECT COUNT(*) FROM retail_store_clean),2
) AS transaction_precentage

FROM retail_store_clean
GROUP BY location;

-- AVERAGE REVENUE OVERALL
SELECT 
    SUM(revenue) * 1.0 / COUNT(*) AS average_revenue
FROM retail_store_clean;

-- TIME and TREND
SELECT
transaction_date,
SUM(revenue) AS daily_revenue
FROM retail_store_clean
GROUP BY transaction_date
ORDER BY transaction_date;

-- PAYMENT METHOD ANALYSIS
SELECT 
payment_method,
SUM(revenue) AS total_revenue,
COUNT(*) AS total_transactions
FROM retail_store_clean
GROUP BY payment_method;

-- DISCOUNT IMPACT TO REVENUE AND PRECENTAGE
SELECT
discount_applied,
SUM(revenue) AS total_revenue,
COUNT(*) AS total_transactions,
AVG(revenue) AS avg_transaction_value,
 ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM retail_store_clean),
        2
    ) AS transaction_percentage
FROM retail_store_clean
GROUP BY discount_applied

-- DISCOUNT / NON-DISCOUNT REVENUE PRECENTAGE
SELECT 
    discount_applied,
    SUM(revenue) AS total_revenue,
    ROUND(
        SUM(revenue) * 100.0 / (SELECT SUM(revenue) FROM retail_store_clean),
        2
    ) AS revenue_percentage
FROM retail_store_clean
GROUP BY discount_applied;