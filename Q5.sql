-- List the top 5 most ordered pizza types along with their quantities

USE pizza;
SELECT pizza_types.name,SUM(order_details_1.quantity) 
AS total_quantity FROM pizzas
JOIN order_details_1 ON pizzas.pizza_id=order_details_1.pizza_id 
JOIN pizza_types ON pizza_types.pizza_type_id=pizzas.pizza_type_id 
GROUP BY name ORDER BY total_quantity DESC LIMIT 5;