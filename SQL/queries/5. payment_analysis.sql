-- 5.1: Total payment value
SELECT ROUND(SUM(payment_value)::numeric, 2) AS total_payments
FROM payments;

-- 5.2: Payment method distribution
SELECT 
    payment_type, 
    COUNT(*) AS count, 
    ROUND(SUM(payment_value)::numeric, 2) AS total_value
FROM payments
GROUP BY payment_type
ORDER BY total_value DESC;

-- 5.3: Average number of installments per payment type
SELECT 
    payment_type, 
    ROUND(AVG(payment_installments)::numeric, 2) AS avg_installments
FROM payments
GROUP BY payment_type;