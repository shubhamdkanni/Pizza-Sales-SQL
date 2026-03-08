-- Join the necessary tables to find the total 
-- quantity of each pizza category ordered.

USE pizza;
SELECT pizza_types.category,SUM(order_details_1.quantity) AS total_quantity
FROM pizzas JOIN order_details_1 ON order_details_1.pizza_id=pizzas.pizza_id
JOIN pizza_types ON pizzas.pizza_type_id=pizza_types.pizza_type_id
GROUP BY category ORDER BY total_quantity DESC;