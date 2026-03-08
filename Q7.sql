-- Determine the distribution of the orders by hour of the day

USE pizza;
SELECT 
    HOUR(order_time) AS Hour,
    COUNT(HOUR(order_time)) AS total_order
FROM
    orders
GROUP BY HOUR(order_time) ORDER BY Hour ASC;