-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.

USE pizza;
SELECT category,name,revenue FROM
(SELECT category,name,revenue,RANK() OVER(partition by category order by revenue DESC) 
as rn FROM
(SELECT pizza_types.category,pizza_types.name,ROUND(SUM((pizzas.price * order_details_1.quantity)),2) AS revenue
FROM pizza_types JOIN pizzas
ON pizzas.pizza_type_id=pizza_types.pizza_type_id
JOIN order_details_1
ON order_details_1.pizza_id=pizzas.pizza_id 
GROUP BY category,name) as a) as b WHERE rn<=3;