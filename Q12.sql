-- Analyze the cumulative revenue generated over time.

USE pizza;
SELECT order_date, ROUND(SUM(revenue) OVER(order by order_date),2) as cumulative_revenue
FROM
 (SELECT (orders.order_date) ,
    ROUND(SUM(pizzas.price * order_details_1.quantity),
            2) AS revenue
FROM
    order_details_1
        JOIN
    pizzas ON pizzas.pizza_id = order_details_1.pizza_id
    JOIN orders ON order_details_1.order_id=orders.order_id

GROUP BY (orders.order_date)) as Sales;