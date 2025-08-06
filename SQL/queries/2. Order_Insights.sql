-- 2.1: Total orders
SELECT COUNT(*) AS total_orders FROM orders;

-- 2.2: Orders by status
SELECT 
    CASE 
        WHEN order_approved_at IS NOT NULL THEN 'Approved'
        ELSE 'Not Approved'
    END AS approval_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY approval_status
ORDER BY order_count DESC;

-- 2.3: Monthly order trend
SELECT 
    DATE_TRUNC('month', order_purchase_timestamp::timestamp) AS month,
    COUNT(*) AS order_count
FROM orders
GROUP BY month
ORDER BY month;

-- 2.4: Average delivery time (in days)
SELECT 
    ROUND(AVG(EXTRACT(EPOCH FROM (order_approved_at::timestamp - order_purchase_timestamp::timestamp)) / 86400), 2) AS avg_approval_days
FROM orders
WHERE order_approved_at IS NOT NULL AND order_purchase_timestamp IS NOT NULL;
