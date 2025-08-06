-- 6.1: Revenue by product category
SELECT 
    p.product_category_name,
    ROUND(SUM(oi.price)::numeric, 2) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC
LIMIT 10;

-- 6.2: Revenue per customer (Top 10)
SELECT 
    c.customer_id,
    COUNT(DISTINCT o.order_id) AS num_orders,
    ROUND(SUM(oi.price)::numeric, 2) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;


-- 6.3: Average order value (AOV)
SELECT 
    ROUND((SUM(price)::numeric / COUNT(DISTINCT order_id))::numeric, 2) AS avg_order_value
FROM order_items;


-- 6.4: City-wise revenue
SELECT 
    c.customer_city,
    ROUND(SUM(oi.price)::numeric, 2) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;


-- 6.5: Most used payment type per state
SELECT DISTINCT ON (c.customer_state)
    c.customer_state,
    p.payment_type,
    COUNT(*) AS usage
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_state, p.payment_type
ORDER BY c.customer_state, usage DESC;