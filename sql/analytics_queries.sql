SELECT
    city,
    SUM(amount) AS total_revenue
FROM kafka_analytics.gold.fact_orders
GROUP BY city
ORDER BY total_revenue DESC;