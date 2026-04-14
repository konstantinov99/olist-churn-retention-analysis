DROP TABLE IF EXISTS mart.customers;

CREATE TABLE mart.customers AS
SELECT
    customer_unique_id,
    COUNT(*) AS orders_cnt,
    SUM(payment_value) AS revenue,
    AVG(payment_value) AS avg_check,
    AVG(items_cnt) AS avg_items,
    AVG(review_score) AS avg_review,
    AVG(delivery_date - order_date) AS avg_delivery_days,
    MAX(churn_90) AS churn
FROM mart.churn
GROUP BY 1;