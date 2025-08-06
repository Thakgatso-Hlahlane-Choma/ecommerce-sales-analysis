-- 4.1: Total order items
SELECT COUNT(*) AS total_order_items FROM order_items;

-- 4.2: Top 10 most sold products
SELECT 
    p.product_category_name,
    COUNT(*) AS total_items_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;

-- 4.3: Total revenue (excluding freight)
SELECT ROUND(SUM(price)::numeric, 2) AS total_revenue
FROM order_items;

-- 4.4: Total shipping cost (freight)
SELECT ROUND(SUM(shipping_charges)::numeric, 2) AS total_shipping_cost
FROM order_items;

-- 4.5: Average basket size (items per order)
SELECT ROUND(AVG(items_per_order)::numeric, 2) AS avg_items_per_order
FROM (
    SELECT order_id, COUNT(*) AS items_per_order
    FROM order_items
    GROUP BY order_id
) sub;