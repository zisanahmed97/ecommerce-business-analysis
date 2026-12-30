USE olist_ecommerce;

SELECT
    'orders' AS table_name,
    SUM(order_purchase_timestamp IS NULL) AS missing_purchase_date,
    SUM(order_approved_at IS NULL) AS missing_approval_date,
    SUM(order_delivered_customer_date IS NULL) AS missing_delivery_date,
    SUM(order_delivered_carrier_date IS NULL) AS missing_carrier_date
FROM orders

UNION ALL

SELECT
    'products',
    SUM(product_category_name IS NULL),
    SUM(product_name_lenght IS NULL),
    SUM(product_description_lenght IS NULL),
    SUM(product_photos_qty IS NULL)
FROM products

UNION ALL

SELECT
    'order_reviews',
    SUM(review_score IS NULL),
    SUM(review_comment_title IS NULL),
    SUM(review_comment_message IS NULL),
    SUM(review_creation_date IS NULL)
FROM order_reviews;