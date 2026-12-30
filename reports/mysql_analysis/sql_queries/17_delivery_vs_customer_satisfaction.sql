USE olist_ecommerce;

SELECT
    CASE
        WHEN o.order_delivered_customer_date
             > o.order_estimated_delivery_date
            THEN 'Late Delivery'
        ELSE 'Early / On-Time Delivery'
    END AS delivery_status,

    COUNT(r.review_id) AS total_reviews,

    ROUND(AVG(r.review_score), 2) AS average_review_score,

    SUM(r.review_score <= 2) AS negative_reviews,

    ROUND(
        SUM(r.review_score <= 2) * 100.0 /
        COUNT(r.review_id),
        2
    ) AS negative_review_percentage

FROM orders o
JOIN order_reviews r
    ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
  AND r.review_score IS NOT NULL

GROUP BY delivery_status
ORDER BY negative_review_percentage DESC;