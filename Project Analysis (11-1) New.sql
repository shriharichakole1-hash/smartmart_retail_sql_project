# let me set the default database
use smartmart_retail_sql_project;

######################### 1. Customer Analysis #########################
# 1. Management wants to know the total number of customers available for sales and marketing campaigns.
SELECT COUNT(*) AS total_customers
FROM customers;
# 2.Management wants to understand which cities have the strongest customer presence. 
SELECT 
    city,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;
# 3. Find the top 10 CUstomers
SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_revenue DESC
LIMIT 10;
# 4. Management wants to know how many customers are purchasing more than once.
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

# 5. The company wants to identify registered customers who have not placed any orders.
SELECT 
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
# 6. Management wants to segment customers based on total spending.
WITH customer_revenue AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    JOIN order_items oi 
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT 
    customer_id,
    customer_name,
    ROUND(total_spent, 2) AS total_spent,
    CASE
        WHEN total_spent >= 100000 THEN 'VIP Customer'
        WHEN total_spent >= 50000 THEN 'High Value Customer'
        WHEN total_spent >= 20000 THEN 'Regular Customer'
        ELSE 'Low Value Customer'
    END AS customer_segment
FROM customer_revenue
ORDER BY total_spent DESC;




























