
-- Task 6: Sales Trend Analysis Using Aggregations

-- Monthly revenue and order volume
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

-- Top 3 months by sales
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS revenue
FROM online_sales
GROUP BY year, month
ORDER BY revenue DESC
LIMIT 3;
