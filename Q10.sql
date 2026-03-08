-- Determine the top 3 most ordered pizza types based on revenue

USE pizza;
SELECT pizza_types.name,SUM((pizzas.price * order_details_1.quantity)) AS revenue
FROM pizza_types JOIN pizzas
ON pizzas.pizza_type_id=pizza_types.pizza_type_id
JOIN order_details_1
ON order_details_1.pizza_id=pizzas.pizza_id 
GROUP BY name ORDER BY revenue DESC LIMIT 3;