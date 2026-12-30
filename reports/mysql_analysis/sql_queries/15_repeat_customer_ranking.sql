USE olist_ecommerce;

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
),

customer_ranking AS (
    SELECT
        customer_unique_id,
        total_orders,
        DENSE_RANK() OVER (
            ORDER BY total_orders DESC
        ) AS customer_rank
    FROM customer_orders
)

SELECT *
FROM customer_ranking
WHERE total_orders > 1
ORDER BY customer_rank, total_orders DESC
LIMIT 10;