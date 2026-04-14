DROP TABLE IF EXISTS mart.churn;

CREATE TABLE mart.churn AS
WITH t AS (
    SELECT *,
        LEAD(order_date) OVER (
            PARTITION BY customer_unique_id
            ORDER BY order_date
        ) AS next_order_date
    FROM mart.base
)
SELECT *,
    CASE
        WHEN next_order_date IS NULL THEN 1
        WHEN next_order_date - order_date > 90 THEN 1
        ELSE 0
    END AS churn_90
FROM t;