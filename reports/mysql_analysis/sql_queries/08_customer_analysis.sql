USE olist_ecommerce;

SELECT
    COUNT(DISTINCT customer_unique_id) AS total_unique_customers,
    COUNT(DISTINCT customer_id) AS total_customer_records,
    COUNT(DISTINCT customer_state) AS total_states,
    COUNT(DISTINCT customer_city) AS total_cities
FROM customers;

SELECT
    COUNT(*) AS total_customers,
    SUM(order_count > 1) AS repeat_customers,
    SUM(order_count = 1) AS one_time_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_orders;