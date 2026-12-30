USE olist_ecommerce;

SELECT
    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END AS customer_sentiment,

    COUNT(*) AS total_reviews,

    ROUND(AVG(review_score), 2) AS average_rating,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM order_reviews),
        2
    ) AS percentage

FROM order_reviews
WHERE review_score IS NOT NULL
GROUP BY customer_sentiment
ORDER BY total_reviews DESC;