-- basic checks
SELECT COUNT(*) FROM mart.base;
SELECT COUNT(*) FROM mart.churn;
SELECT COUNT(*) FROM mart.customers;

-- churn distribution
SELECT churn, COUNT(*) 
FROM mart.customers
GROUP BY churn;

-- sanity checks
SELECT MIN(order_date), MAX(order_date) FROM mart.base;

SELECT AVG(avg_review) FROM mart.customers;

SELECT AVG(avg_delivery_days) FROM mart.customers;