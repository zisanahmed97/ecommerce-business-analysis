USE olist_ecommerce;

WITH category_revenue AS (
    SELECT
        COALESCE(
            t.product_category_name_english,
            p.product_category_name,
            'Unknown'
        ) AS category,
        SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    LEFT JOIN product_category_name_translation t
        ON p.product_category_name = t.product_category_name
    GROUP BY category
),

total_revenue AS (
    SELECT SUM(revenue) AS overall_revenue
    FROM category_revenue
)

SELECT
    cr.category,
    ROUND(cr.revenue, 2) AS category_revenue,
    ROUND(
        cr.revenue * 100.0 / tr.overall_revenue,
        2
    ) AS revenue_contribution_percentage
FROM category_revenue cr
CROSS JOIN total_revenue tr
ORDER BY cr.revenue DESC
LIMIT 10;