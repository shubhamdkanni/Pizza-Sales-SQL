-- Identify the most common pizza size ordered

USE pizza;

SELECT pizzas.size,SUM(order_details_1.quantity) AS total_ordered FROM order_details_1 JOIN 
pizzas ON 
order_details_1.pizza_id=pizzas.pizza_id
GROUP BY size ORDER BY total_ordered DESC LIMIT 1 ;