-- 3.1: Total number of products
SELECT COUNT(*) AS total_products FROM products;

-- 3.2: Top 10 most common product categories
SELECT product_category_name, COUNT(*) AS total_products
FROM products
GROUP BY product_category_name
ORDER BY total_products DESC
LIMIT 10;

-- 3.3: Average weight and dimensions per category
SELECT 
    product_category_name,
    ROUND(AVG(product_weight_g)::numeric, 2) AS avg_weight_g,
    ROUND(AVG(product_length_cm)::numeric, 2) AS avg_length_cm,
    ROUND(AVG(product_height_cm)::numeric, 2) AS avg_height_cm,
    ROUND(AVG(product_width_cm)::numeric, 2) AS avg_width_cm
FROM products
GROUP BY product_category_name
ORDER BY avg_weight_g DESC;

