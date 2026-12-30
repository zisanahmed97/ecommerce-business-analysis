USE olist_ecommerce;

SELECT
    CASE
        WHEN order_delivered_customer_date
             < order_estimated_delivery_date
            THEN 'Early Delivery'
        WHEN order_delivered_customer_date
             > order_estimated_delivery_date
            THEN 'Late Delivery'
        ELSE 'On Time'
    END AS delivery_status,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                HOUR,
                order_purchase_timestamp,
                order_delivered_customer_date
            ) / 24
        ), 2
    ) AS average_delivery_days

FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL

GROUP BY delivery_status
ORDER BY total_orders DESC;