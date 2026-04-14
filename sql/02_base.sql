DROP TABLE IF EXISTS mart.base;

CREATE TABLE mart.base AS
SELECT
    c.customer_unique_id,
    o.order_id,
    o.order_purchase_timestamp::date AS order_date,
    o.order_delivered_customer_date::date AS delivery_date,
    SUM(p.payment_value) AS payment_value,
    COUNT(i.order_item_id) AS items_cnt,
    AVG(r.review_score) AS review_score
FROM raw.orders o
JOIN raw.customers c ON o.customer_id = c.customer_id
LEFT JOIN raw.payments p ON o.order_id = p.order_id
LEFT JOIN raw.order_items i ON o.order_id = i.order_id
LEFT JOIN raw.reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1,2,3,4;