-- Calculate the percentage contribution of each pizza types to total revenue.

USE pizza;
 SELECT pizza_types.name,CONCAT(ROUND(SUM(100*pizzas.price * order_details_1.quantity/(SELECT 
    ROUND(SUM(pizzas.price * order_details_1.quantity),
            2) AS 'Total Revenue'
FROM
    order_details_1
        JOIN
    pizzas ON pizzas.pizza_id = order_details_1.pizza_id)),2),"%") AS percentage
 
FROM pizza_types JOIN pizzas
ON pizzas.pizza_type_id=pizza_types.pizza_type_id
JOIN order_details_1
ON order_details_1.pizza_id=pizzas.pizza_id 
GROUP BY pizza_types.name
 
 ORDER BY percentage DESC;
 
 -- WITH cte AS (SELECT		p2.name ,  ROUND(SUM(p1.price *p3.quantity),2) AS revenue
 			-- FROM		pizzas p1
			-- JOIN		pizza_types p2 ON
						-- p1.pizza_type_id = p2.pizza_type_id
			-- JOIN		order_details_1 p3 ON p1.pizza_id = p3.pizza_id
			-- GROUP BY	p2.name),cte3 AS	(SELECT  	name , revenue,
			-- SUM(revenue ) OVER() AS total_revenue FROM	cte)
-- SELECT 		name, ROUND((revenue / total_revenue)*100,2) AS revenue_percentage 
-- FROM		cte3
-- ORDER BY	revenue_percentage DESC;