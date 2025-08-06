-- 1.1: Number of unique customers
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM customers;

-- 1.2: Top 10 cities with most customers
SELECT customer_city, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;

-- 1.3: Customer count per state
SELECT customer_state, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;